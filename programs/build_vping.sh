build() {
    echo "Building ping..."
    cd vping/;v .
}

install() {
    echo "Installing ping..."
    cp vping /rootfs/bin/vping
}
