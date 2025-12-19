#!/bin/sh

echo "Welcome to a chrooted environment featuring V userland applications with minimal exceptions."
echo "Good luck!"
echo "Reminder: CTRL + C to exit"
echo "---"
docker run --rm -v $(pwd)/programs/:/programs/ -v $(pwd)/rootfs/:/rootfs/ --privileged -it alpine:latest /bin/sh /programs/run_world.sh
