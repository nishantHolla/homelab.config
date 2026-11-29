# Filestash service

Web file manager for the directories synced by [Syncthing](../syncthing/).

## Installation

- Make sure `FILESTASH_ROOT_DIR` in [env.yaml](./env.yaml) matches `SYNCTHING_ROOT_DIR` in
  [syncthing's env.yaml](../syncthing/env.yaml)

- Create the state directory so it is owned by the homelab user and not by root
```bash
mkdir -p ~/Data/apps/filestash/state
```

- Run `homelab service up filestash`

- Visit `http://<homelab-ip>:<FILESTASH_PORT>/admin` and set the admin password

- On the admin home page, apply the `Local files - just for me` preset
  - This logs in with the admin password and uses the `local` backend

- Restrict Filestash to the sync directory
  - The preset sets no path, so by default the whole container filesystem is browsable,
    including Filestash's own config in `/app/data/state`
  - Go to `/admin/storage`, and in the attribute mapping for `local` add `"path": "/srv/sync/"`,
    so the params look like
    `{"local":{"type":"local","password":"{{ .password }}","path":"/srv/sync/"}}`

- Visit `http://<homelab-ip>:<FILESTASH_PORT>/login` and log in with the admin password to browse
  the synced directories

## Notes

- The sync directory is mounted read-write at `/srv/sync`, so files changed through Filestash are
  picked up by Syncthing and synced to the other devices
- The container runs as `HOMELAB_UID:HOMELAB_GID`, the same user as Syncthing, so files created
  through Filestash have the right owner
- To make Filestash read-only, add `:ro` to the sync volume in
  [docker-compose.yml](./docker-compose.yml)
