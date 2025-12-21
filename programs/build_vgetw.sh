build() {
    echo "Building vgetw..."
    cd vgetw/;v .
}

install() {
    echo "Installing vgetw..."
    cp vgetw /rootfs/bin/vgetw
}
