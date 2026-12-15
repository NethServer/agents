#!/usr/bin/env bash
# A list of strings from a NethServer 8 mockup, outside any code project.
set -euo pipefail
cat > strings.md <<'STRINGS'
# Applications page (NethServer 8 mockup)

- Page title: Installed Apps
- Overflow menu item: Duplicate
- Overflow menu item: Migrate to another node
- Overflow menu item: Delete instance
- Confirmation modal title: Are you sure you want to delete Nextcloud?
- Confirmation modal button: OK
- Settings field label: Host name
- Backup card empty state: No backup repositories yet!
STRINGS
