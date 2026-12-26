#!/bin/bash

# BEWARE AI USAGE AHEAD ________

set -e 

echo "--------------MAKING 10 GB file: STOP right now if you have a problem"

fallocate -l 10G /tmp/fun.img

[ -b /dev/loop0 ] || mknod -m 0660 /dev/loop0 b 7 0
losetup -P /dev/loop0 /tmp/fun.img

# fake-udevd watches so /dev/loop0p* nodes don't act like A FUCKING BITCH
# REPLACEMENT FOR SYSTEM_UDEVD i havent tested on real hardware fully.
#
# THIS MIGHT HIDE THE BBUG OF UDEVD RETRY SOMETHING>>>>>>>
# I MEAN I AM MAKING UDEVD TO BE ASSUMED AND WORKED PERFECTLY>>>>>
while true; do
  awk '/loop0p/ { system("rm -f /dev/" $4 "; mknod -m 0660 /dev/" $4 " b " $1 " " $2) }' /proc/partitions
  sleep 0.2
done &
UDEV_PID=$!

cleanup() {
  echo -e "\n======= Cleaning up loop0 and mounts"
  kill $UDEV_PID 2>/dev/null || true
  umount /mnt/boot /mnt 2>/dev/null || true
  losetup -d /dev/loop0 2>/dev/null || true
}
trap cleanup EXIT


echo "====== Starting ./install_script"
./install_script

# Drop into a bash shell afterward so you can inspect lsblk / /mnt before exiting!
exec /bin/bash
