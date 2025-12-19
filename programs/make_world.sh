#!/bin/sh

echo "Extracting LD..."
mkdir -p /rootfs/usr/aarch64-alpine-linux-musl/bin/

mkdir -p /rootfs/lib/
cp -r /usr/aarch64-alpine-linux-musl/bin/ /rootfs/usr/aarch64-alpine-linux-musl/bin/
cp -f /lib/ld-musl-aarch64.so.1 /rootfs/lib/ld-musl-aarch64.so.1
cp -f /lib/libc.musl-aarch64.so.1 /lib/libc.musl-aarch64.so.1

echo "Extracting libs..."
mkdir -p /rootfs/usr/lib
cp -r /usr/lib/*.so /rootfs/usr/lib
cp -r /usr/lib/*.so.* /rootfs/usr/lib
cp -r /usr/lib/*.a /rootfs/usr/lib
cp -r /usr/lib/*.o /rootfs/usr/lib

mkdir -p /rootfs/bin/

# Find every build_*.sh in this folder and build it, clunky build system
find . -maxdepth 1 -name 'build_*.sh' -type f | while IFS= read -r file; do
    # Save current directory
    ORIGINAL_DIR="$PWD"

    echo "Processing $file..."

    # Source the file to load its functions
    . "$file"

    # Check if build function exists and run it
    if command -v build >/dev/null 2>&1; then
        echo "Running build() from $file"
        build
    else
        echo "Warning: build() function not found in $file"
    fi

    # Check if install function exists and run it
    if command -v install >/dev/null 2>&1; then
        echo "Running install() from $file"
        install
    else
        echo "Warning: install() function not found in $file"
    fi

    # Return to original directory
    cd "$ORIGINAL_DIR"

    echo "Finished processing $file"
    echo "---"
done

echo "All build scripts processed."
