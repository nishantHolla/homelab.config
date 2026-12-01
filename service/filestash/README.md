# Filestash service

## Installation

- Run `homelab service up filestash`

- Change ownership of `${HOMELAB_DATA_DIR}/apps/filestash` to regular user

- Visit `http://<homelab-ip>:<FILESTASH_PORT>` to setup the admin account

- Under `Storage` tab, select `local` storage backend, then under `Attribute Mapping` give the local
storage a password and set the path to `/srv/sync`
