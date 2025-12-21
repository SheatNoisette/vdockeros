build() {
    echo "Building vahexdump..."
    cd vahexdump/;v .
}

install() {
    echo "Installing vgetw..."
    cp vahexdump /rootfs/bin/vahexdump
}
