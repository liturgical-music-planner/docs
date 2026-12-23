# Less than 1 GB free

Severity: warning.

## What this means

The disk holding the uploaded files is almost full.

## How to fix it

Free some space or enlarge the disk. `df -h` shows usage; `docker image prune` removes unused, untagged Docker images. Do not delete the Docker volumes: they contain your data.
