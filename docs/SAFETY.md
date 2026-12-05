# Installer safety and recovery

Kali Nexus targets Kali Rolling with the Hyprland 0.57+ Lua configuration format.

- The installer uses the APT repositories already configured on the machine.
- It checks that every required package has an install candidate before changing user configuration.
- It does not add third-party repositories, replace the display manager, uninstall XFCE, or modify system-wide login configuration.
- Existing `hypr`, `waybar`, `wofi`, `kitty`, and `mako` directories are backed up under `~/.local/share/kali-nexus/backups/<timestamp>/`.
- Personal wallpaper files in `~/Pictures/Wallpapers` are not managed or deleted by the installer.
- Rollback restores directories that were present in the backup. If a directory did not exist before installation, rollback leaves the newly created directory untouched to avoid deleting later user data.
- Rollback does not remove installed packages.

Keep your existing desktop session available until Hyprland has been launched and tested successfully.
