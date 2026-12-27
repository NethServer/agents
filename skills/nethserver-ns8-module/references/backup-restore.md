# Backup, restore, volumes, upgrades

## Backup & Restore

### Declaring what to back up (state-include.conf)
`imageroot/etc/state-include.conf` lists paths relative to the module home. Use `state/<file>` for files in `AGENT_STATE_DIR` and `volumes/<name>` for Podman volumes (`<module_id>-<name>` when rootful). `state/environment` is always included automatically.

**Only include files that are NOT provided by the module image.** If a file in `state/` is derived from or identical to a file shipped in `imageroot/` (e.g. `state/initdb.d/init.sql` copied from `imageroot/sql/init.sql`), do NOT back it up — regenerate it during restore instead. Back up only:
- User data volumes (`volumes/myapp-data`)
- SQL/DB dumps (`state/mydb.sql`, `state/mydb.pg_dump`)
- Secrets generated at install time (`state/passwords.env`)
- Any runtime state not reproducible from the image

### Excluding files (state-exclude.conf)
`imageroot/etc/state-exclude.conf` — paths to skip, same relative paths as `state-include.conf`, passed to restic as `--exclude-file`. Use it to drop files from an included volume, e.g. caches, temp files, or live DB files already saved by a dump in `module-dump-state`:
```
volumes/myapp-data/cache
volumes/myapp-data/app.db*
```

### Restore sequence
`imageroot/actions/restore-module/` — numbered steps, `10restore` inherited (Restic).

- `06copyenv`: `state/environment` is not extracted. Read old values from `request['environment']`, set them with `agent.set_env()`.
- `40restoreDB`: load SQL dump via ephemeral container (see patterns below)
- `50...`: calls `configure-module` via `agent.tasks.run()`, then fails if `ret['exit_code'] != 0`, or the restore reports success on a broken module

> **⚠️ Pass every `configure-module` field, read from the restored environment.** Missing
> fields reset the admin's settings. List them from `configure-module/validate-input.json`.
> Always pass `lets_encrypt: False` on restore, clone or move: DNS may not point here yet,
> and the failed certificate check fails the whole restore.
> Env values are strings: compare booleans with `.lower() == "true"`, use `.get()` with a default for optional variables.
> See https://nethserver.github.io/ns8-core/modules/backup_restore/

**No migrations in `restore-module`.** A restore installs the module version that made the backup, so data and settings migrations go only in `imageroot/update-module.d/`. Traefik is the exception: see <https://nethserver.github.io/ns8-core/modules/backup_restore/#module-version-and-migrations>.

### MariaDB
- **Dump** (`imageroot/bin/module-dump-state`, CWD=`state/`): `podman exec mariadb-app mysqldump --databases mydb --default-character-set=utf8mb4 --single-transaction --quick --add-drop-table --skip-dump-date > mydb.sql`
- **Cleanup** (`imageroot/bin/module-cleanup-state`): `rm -vf mydb.sql`
- **Restore** (`40restoreDB`): move `mydb.sql` into `initdb.d/`, add `zz_restore.sh` that calls `docker_temp_server_stop`, launch ephemeral `${MARIADB_IMAGE}` with `--volume=./initdb.d:/docker-entrypoint-initdb.d:z --volume mysql-data:/var/lib/mysql/:Z`. MariaDB entrypoint auto-executes the SQL, then the script stops the container.
- **Reference**: ns8-sogo

`state-include.conf`: `state/mydb.sql` + `volumes/mysql-data`

### PostgreSQL
- **Dump** (`imageroot/bin/module-dump-state`): `podman exec postgres-app pg_dump -U myuser --format=c mydb > mydb.pg_dump` (custom format for `pg_restore`)
- **Cleanup** (`imageroot/bin/module-cleanup-state`): `rm -vf mydb.pg_dump`
- **Restore** (`40restore-postgres`): create `restore/mydb_restore.sh` with `pg_restore --no-owner --no-privileges`, launch ephemeral `${POSTGRES_IMAGE}` with dump **piped via stdin** (`< mydb.pg_dump`), script calls `docker_temp_server_stop` on exit.
- **Reference**: ns8-mattermost

`state-include.conf`: `state/mydb.pg_dump` + `volumes/postgres-data`

### Clone vs restore
- **restore-module**: Restic restores files listed in `etc/state-include.conf` → `40restoreDB` loads SQL dump → a `50...` step calls `configure-module`.
- **clone-module**: core rsyncs `state/` and every volume from the source. No restic, no SQL dump. Missing env vars come from the source. The `50...` step calls `configure-module` from `os.environ`, with `lets_encrypt: False`.

To skip files during the copy, use `imageroot/etc/state-filter-rules.rsync`. See https://nethserver.github.io/ns8-core/core/clone_module/

Dump/cleanup scripts (`imageroot/bin/module-dump-state`, `imageroot/bin/module-cleanup-state`) only run during backup — not during clone or restore.

### A copy is identical to its source
A clone, or a restore next to its source (`"replace": false`), is an identical copy: same host name, login and settings, only Let's Encrypt off. Install it, start it and block nothing. The sysadmin decides which instance to keep or rename.

- **Host name already in use**: not an error, even when another application has it. Do not skip the route, keep the copy stopped or ask for a new name.
- **User domain missing**: not an error. Keep the domain and the group in the settings, do not switch to a local login. The sysadmin restores the domain too, before or after. Until then nobody logs in with it.
- `agent.bind_user_domains()` fails on a missing domain. Skip it in the copy. When the domain comes back, bind it and apply the login settings from an event handler. Handle both `service-ldap-changed` and `user-domain-changed`: a removed internal domain that comes back sends only the first one, an external domain the second one.
- **Settings page**: keep both checks there. A new host name already in use, or an unknown domain, is still an error. When the copy calls `configure-module`, let it through: accept the host name already saved in the instance, or add an optional input that only the clone and restore steps send.
- No warning or confirmation in the UI about copies.

### Volume persistence
Named Podman volumes are created automatically on first use — no label required.
Mount in the systemd service:
```
--volume mysql-data:/var/lib/mysql/:Z
--volume postgres-data:/var/lib/postgresql/data:Z
```

### Additional disks
`--label="org.nethserver.volumes=vol1 vol2"` — marks volumes as candidates for additional-disk placement. At install, the UI prompts the sysadmin to assign them to an extra disk (slower but bigger). Without the label, volumes land in Podman default under the module home. Only use for bulk data (DB, mail, media). Assignments in `/etc/nethserver/volumes.conf`, managed via `volumectl`.

### SELinux volume label flags
- `:z` (shared) — volume accessible by multiple containers within the same pod
- `:Z` (private) — volume exclusive to a single container/service

## Upgrade Hooks
Scripts in `imageroot/update-module.d/` run on `update-module` in lexicographic order.
If a script fails, execution continues with the next one — each script is independent.

Recommended layout: migrations first, then a restart step, then post-restart tasks like reindex or cleanup.
Version-specific migrations go before the restart step so the new code starts on updated data.
