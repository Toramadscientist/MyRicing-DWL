#!/bin/sh

REPO="$HOME/MyRicing-DWL"

cp -r ~/.config/waybar/* "$REPO/waybar/"
cp -r ~/.config/rofi/* "$REPO/rofi/"
cp ~/.config/kitty/kitty.conf "$REPO/kitty/"
cp ~/.config/matugen/config.toml "$REPO/matugen/"
cp -r ~/.config/matugen/templates/* "$REPO/matugen/templates/"
cp ~/.local/bin/wall "$REPO/bin/"
cp -r ~/wallpaper/* "$REPO/wallpaper/"
cp -r ~/dwl/* "$REPO/dwl/"

cd "$REPO/dwl" && sudo make clean install && make clean

