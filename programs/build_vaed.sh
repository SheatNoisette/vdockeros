build() {
    echo "Building vaed (ed)..."
    cd vaed/;v .
}

install() {
    echo "Installing vaed (ed)..."
    cp vaed /rootfs/bin/vaed
}
