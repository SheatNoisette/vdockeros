#!/bin/sh

# Prepare fake rootfs
mkdir -p rootfs/

# Build everthing
docker build -t vdockeros .

# Run the container to build the rootfs, it will handle it
docker run -v $(pwd)/programs/:/programs/ -v $(pwd)/rootfs/:/rootfs/ --privileged vdockeros
