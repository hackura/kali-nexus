# Installer safety

Kali Nexus does not change system repositories, replace your display manager, uninstall XFCE, or overwrite managed user configurations without a backup.

Existing managed directories are backed up under `~/.local/share/kali-nexus/backups/<timestamp>/`.

The installer checks Hyprland availability in the configured APT sources and does not add third-party repositories. Rollback restores the newest backup for managed directories. It does not uninstall packages. If a managed directory did not exist before installation, rollback leaves the newly created directory in place; remove it manually only if you are sure.

Keep an existing desktop session available until Hyprland has been tested successfully.
