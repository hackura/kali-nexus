# Installation and recovery

## Requirements

Kali Rolling with working APT sources and a graphics driver supported by the packaged Hyprland release. Kali Nexus targets Hyprland 0.57+ and uses `hyprland.lua`, not the removed legacy compositor `.conf` syntax. The default keyboard layout is UK English (`gb`).

## Install

1. Clone the repository: `git clone https://github.com/hackura/kali-nexus.git && cd kali-nexus`
2. Review `install.sh`.
3. Make scripts executable: `chmod +x install.sh scripts/*.sh`.
4. Run the read-only package preflight: `./scripts/preflight.sh`.
5. Run as your regular user: `./install.sh`.
6. Log out and choose **Hyprland** from the login screen session menu. Keep XFCE available as fallback.

The installer requires `hyprland-guiutils` because Hyprland uses it for some built-in dialogs, and verifies package candidates before installing. The preflight check will stop if that package is unavailable. It does not add repositories, remove XFCE, or replace your display manager. The optional `wf-recorder` package enables screen recording; if unavailable in your configured repositories, the rest of the desktop still installs.

## Dell Latitude 5400 keyboard

- **F10 / Print Screen:** area screenshot.
- **Shift + F10 / Shift + Print Screen:** start or stop screen recording (requires `wf-recorder`).
- Depending on Fn-lock, press **Fn + F10** to emit Print Screen.

## Wallpapers and appearance

Create `~/Pictures/Wallpapers` and place PNG, JPG, JPEG, WEBP or JXL images there.

- **Super + W:** choose a wallpaper.
- **Super + Shift + W:** apply a random wallpaper.
- **Super + C → slideshow:** toggle a 5-minute random slideshow.
- **Super + Shift + P:** change accent colour.
- **Super + F1:** toggle glass effects and animations versus lower-resource performance mode.
- **Super + C:** open the control centre.

## Diagnostics

Run `./scripts/check-system.sh` to check required commands and, when available, Lua syntax. In a running session, use `hyprctl configerrors` to inspect compositor configuration errors.

## Rollback

Run `./scripts/uninstall.sh` from the cloned repository. It restores the newest backup for managed configuration folders. Installed packages and personal wallpapers remain.
