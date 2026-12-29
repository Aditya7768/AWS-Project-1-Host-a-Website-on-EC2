#!/bin/bash
# Run on web-nginx. Usage: bash ebs-restore.sh /dev/nvme1n1
# Mounts a volume restored from a snapshot. Does not format it.
set -e
DISK="${1:?Give the disk name, for example /dev/nvme1n1}"
sudo mkdir -p /restore
sudo mount "$DISK" /restore
cat /restore/test.txt
