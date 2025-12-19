#!/bin/sh

set +e

# Ready for takeoff!
mkdir -p /rootfs/proc /rootfs/dev
mount --bind /proc /rootfs/proc
mount --bind /dev /rootfs/dev
chroot /rootfs /lib/ld-musl-aarch64.so.1 /bin/vashell
