build() {
    echo "Building vashell..."
    cd vashell/;v .
}

install() {
    echo "Installing vashell..."
    cp vashell /rootfs/bin/vashell
}
