build() {
    echo "Building vlsh..."
    cd vlsh/;v .
}

install() {
    echo "Installing vlsh..."
    cp vlsh /rootfs/bin/vlsh
    mkdir -p /rootfs/root/
    cp ../files/.vlshrc /rootfs/root/
}
