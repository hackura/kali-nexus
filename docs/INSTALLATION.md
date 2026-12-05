# Installation and recovery

## Requirements

Kali Rolling with working APT sources and a graphics driver supported by the packaged Hyprland release. Kali Nexus targets Hyprland 0.57+ and uses `hyprland.lua`, not the removed legacy compositor `.conf` syntax.

## Install

1. Clone the repository: `git clone https://github.com/hackura/kali-nexus.git && cd kali-nexus`
2. Review `install.sh`.
3. Make scripts executable: `chmod +x install.sh scripts/*.sh`.
4. Run the read-only package preflight: `./scripts/preflight.sh`.
5. Run as your regular user: `./install.sh`.
6. Log out and choose **Hyprland** from the login screen session menu. Keep XFCE available as fallback.

The installer verifies package candidates before installing. It does not add repositories, remove XFCE, or replace your display manager.

## Wallpapers and appearance

Create `~/Pictures/Wallpapers` and place PNG, JPG, JPEG, WEBP or JXL images there.

- **Super + W:** choose a wallpaper.
- **Super + Shift + W:** apply a random wallpaper.
- **Super + C → slideshow:** toggle a 5-minute random wallpaper slideshow.
- **Super + Shift + P:** change accent colour.
- **Super + F1:** toggle glass effects and animations versus lower-resource performance mode.
- **Super + C:** open the control centre.

## Diagnostics

Run `./scripts/check-system.sh` to check required commands and, when available, Lua syntax. In a running session, use `hyprctl configerrors` to inspect compositor configuration errors.

## Rollback

Run `./scripts/uninstall.sh` from the cloned repository. It restores the newest backup for managed configuration folders. Installed packages and personal wallpapers remain.
