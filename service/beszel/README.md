# Beszel service

## Installation

- Run `homelab service up beszel`

- Visit `http://<homelab-ip>:<BESZEL_PORT>` to create the admin account

- Click on `Add agent` button to get the `Token` and `Key`

- Update [./env.yaml](./env.yaml) file with the `Token` for `BESZEL_TOKEN` and `Key` for `BESZEL_KEY`

- If the memory stats are missing, follow this guide [https://akashrajpurohit.com/blog/resolving-missing-memory-stats-in-docker-stats-on-raspberry-pi/](https://akashrajpurohit.com/blog/resolving-missing-memory-stats-in-docker-stats-on-raspberry-pi/)
