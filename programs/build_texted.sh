build() {
    echo "Building text_editor..."
    cd text_editor/;v text_editor.v
}

install() {
    echo "Installing text_editor..."
    cp text_editor /rootfs/bin/text_editor
}
