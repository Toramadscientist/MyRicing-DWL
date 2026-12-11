# MyRicing-DWL

![Screenshot desktop](shot_20261205_114237.png)

Minimalist, keyboard-driven **dwl** (`wlroots-0.20`) Wayland ricing with dynamic Material You color generation powered by **Matugen**.

## Stack & Components

* **Window Manager:** `dwl` (patched with `autostart`, `ipc`, dual-layer borders, & live color reload)
* **Bar:** `waybar`
* **App Launcher / Wallpaper Picker:** `rofi` (`rofi-wayland`)
* **Terminal:** `kitty`
* **Theme Engine:** `matugen`
* **Wallpaper Daemon:** `swaybg` + custom `wall` script

## Installing Dependencies and needed Software

### Arch Linux
```bash
sudo pacman -S --needed \
  base-devel wayland wayland-protocols wlroots0.20 \
  libxkbcommon libinput libxcb xcb-util-wm xorg-xwayland \
  waybar rofi-wayland kitty swaybg matugen \
  pulsemixer grim slurp wl-clipboard ttf-jetbrains-mono-nerd
```

### Debian / Ubuntu
```bash
sudo apt update && sudo apt install -y --no-install-recommends \
  build-essential pkg-config git curl ca-certificates \
  libwayland-dev wayland-protocols libwlroots-dev \
  libxkbcommon-dev libinput-dev libxcb1-dev \
  libxcb-icccm4-dev libxcb-res0-dev xwayland \
  waybar rofi kitty swaybg \
  pulsemixer grim slurp wl-clipboard fonts-jetbrains-mono cargo rustc

cargo install matugen
```

### Fedora
```bash
sudo dnf install -y \
  gcc make pkgconf-pkg-config git curl \
  wayland-devel wayland-protocols-devel wlroots-devel \
  libxkbcommon-devel libinput-devel libxcb-devel \
  xcb-util-wm-devel xorg-x11-server-Xwayland \
  waybar rofi kitty swaybg \
  pulsemixer grim slurp wl-clipboard jetbrains-mono-fonts-all

sudo dnf install -y matugen || cargo install matugen
```

## Directory Structure

```text
MyRicing-DWL/
├── bin/          # Custom wallpaper switcher script (wall)
├── dwl/          # Patched dwl source code, config.h, Makefile, & IPC protocols
├── kitty/        # Kitty terminal configuration
├── matugen/      # Matugen config.toml & color templates (dwl, waybar, rofi, kitty)
├── rofi/         # Rofi launcher & wallpaper menu themes
├── wallpaper/    # Default wallpapers
├── waybar/       # Waybar layout (config.jsonc) & stylesheet (bstyle.css)
└── install.sh    # Automated multi-distro installer (Arch, Debian, Fedora)
```
