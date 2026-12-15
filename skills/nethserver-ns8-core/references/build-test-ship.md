# Testing, test nodes and shipping a change

## Test loops

`AGENTS.md` (Test) gives the commands and `docs/core/testing.md` the `run-ns8-tests`
options, variables and tags. Pick the smallest loop that can fail:

1. `core/agent/test-agent.sh`: seconds, no cluster, an ephemeral Redis in Podman.
2. `yarn lint` in `core/ui`: there is no UI unit suite, `package.json` has no test
   script. The real UI cases are Robot cases tagged `ui` in loop 3.
3. `run-ns8-tests`: minutes, a live leader over SSH. Against a provisioned cluster,
   add `--exclude install --exclude uninstall`.

There is no Python linter configuration. Follow the surrounding action scripts.

## UI screenshot test

`core/tests/10__cluster_sanity/35__ui.robot` takes screenshots of the core pages. It
is tagged `ui` and uses the Robot Framework Browser library. It opens each page and
waits until its title is visible before it takes the screenshot. If the title is not
visible within 10 seconds, the test fails.

CI runs it only on Renovate branches whose last commit changes `core/ui/` or
`core/build-image.sh` (`ui_tests_strategy: on_renovate_ui_change` in
`.github/workflows/tests.yml`). So the pull request that changes a page passes CI, and
the next Renovate pull request that changes `core/ui/` or `core/build-image.sh` fails.

| Core UI element | Selector in the test |
|---|---|
| Login page: field labels "Username" and "Password", buttons "Continue" and "Log in" | `Fill Text text="Username"`, `Click button >> text="Continue"` |
| The element shown after the login | `css=#main-content` |
| The routes of the pages | `Go To https://${NODE_ADDR}/cluster-admin/#/status`, `#/nodes`, `#/software-center` |
| The `h2` page titles "Cluster status", "Nodes", "Software center" | `h2 >> text="Cluster status"` |
| The `aria-label` of the application launcher button | `button[aria-label="Application launcher"]` |

When you change one of these elements, update the test in the same pull request.
`text="..."` matches the whole text exactly and is case-sensitive, and the test reads
the English strings. To run it before you open the pull request, point a test node
at your core image (see "Iterating against a test node" below), then use loop 3 above
with `RUN_UI_TESTS=true`.

If a Renovate pull request already fails on this test, fix the test in a separate pull
request and run the test locally: CI does not run it, because that pull request
changes only `core/tests/`. After the merge, rebase the Renovate pull request.

The module tests copy the login keyword of this test, `Login to cluster-admin`, in a
`.robot` or a `.resource` file. A change to the login page or to `#main-content` also
breaks them. To find them:
`gh search code --owner NethServer --limit 100 'Login to cluster-admin'`.

## Iterating against a test node

This concerns the backend. The UI has its own live loop, in `references/core-ui.md`.

No helper pushes a working tree onto a running node. Every change goes through an
image: `core/build-image.sh`, `buildah push` to a personal tag, then the node.
`docs/quickstart.md` covers `install.sh` with custom images, `podman rmi` of a stale
tag and `cluster/override/modules`.

To re-push a mutable tag onto an existing application instance, use
`update-module <image-url> <instance-id> --force`, same reason as on `update-core`.

## Shipping a change to existing clusters

A new image does not migrate an installed cluster. A new Redis key, a changed grant, a
renamed unit reach existing installations only through an update hook.
`docs/core/updates.md` describes the two stages, the order and the idempotency rule.
Pick the directory by when the change must happen:

| Directory under `core/imageroot` | Stage | Runs on |
|---|---|---|
| `var/lib/nethserver/node/update-core.d/` | 1, after the image is replaced | every node |
| `var/lib/nethserver/cluster/update-core-pre-modules.d/` | 2, before core modules update | leader |
| `var/lib/nethserver/cluster/update-core-post-modules.d/` | 2, after they update | leader |

Traps the docs do not state:

- A hook without the executable bit is skipped, with only a debug-level message.
- A failing hook never stops the update. `cluster/bin/run-scriptdir` exits 1, but its
  caller `update-core/70update_modules` discards that code.
- Scripts come from the new image, so a hook always describes the migration into its
  own version.
- New grants go in `cluster/update-core-pre-modules.d/50update_grants`. The node copy
  has not changed since 2.4.
- A branch tag is not Semver, so it counts as `0.0.0` and `update-core/50update` exits
  before pulling. `docs/core/updates.md` says the update continues. The code wins.
  Without `--force` the pull also skips a tag already in local storage.
- Once a branch tag is installed, it counts as `9999.9999.9999`. Every later update,
  even to a release tag, needs `--force`.

```bash
update-core ghcr.io/nethserver/core:my-branch --force
update-core ghcr.io/nethserver/core:<tag> --nodes 1 2   # discouraged outside development
```

## Developer CLI helpers

The `nethserver-admin` skill documents the cluster-wide commands (`api-cli`,
`runagent`, `volumectl`, `update-core` and the rest). `runagent` is the development one:
it runs a command in an agent's environment, so you can replay a step without building
an image.

```bash
runagent -l                        # which agents are running
runagent -c python3 ./50update     # cluster agent, keep the current directory
runagent -m node -c ./50update     # the node agent
runagent -m <module_id> <command>  # a module agent
```

Without `-c`, `runagent` changes directory to the agent's `AGENT_STATE_DIR` first.
