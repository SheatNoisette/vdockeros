# Compile coreutils

build() {
    # Remove stats for now
    rm -r -f coreutils/src/stat

    echo "Building coreutils..."
    cd coreutils/;make
}

install() {
    echo "Installing coreutils..."
    cp -r /programs/coreutils/bin/* /rootfs/bin/
}
