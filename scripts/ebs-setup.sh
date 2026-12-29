#!/bin/bash
# Run on web-apache. Usage: bash ebs-setup.sh /dev/nvme1n1
# WARNING: formats the disk. Use only on a new, empty volume (check with lsblk).
set -e
DISK="${1:?Give the disk name, for example /dev/nvme1n1}"
sudo mkfs -t xfs "$DISK"
sudo mkdir -p /data
sudo mount "$DISK" /data
echo "my important file" | sudo tee /data/test.txt
