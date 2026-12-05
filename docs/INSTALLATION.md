# Installation and recovery

1. Clone the repository and inspect `install.sh`.
2. Run `chmod +x install.sh scripts/*.sh`.
3. Run `./install.sh` as your regular user.
4. Log out and choose the Hyprland session at the login screen.

The installer uses the existing APT sources. It does not add repositories, remove XFCE, or replace your display manager. If Hyprland is not available in the configured repositories, it stops before copying desktop configs.

Existing managed configuration folders are backed up in `~/.local/share/kali-nexus/backups/`. Run `./scripts/uninstall.sh` to restore the newest backup. Packages are not removed during rollback.

Run `./scripts/check-system.sh` to check whether the main desktop commands are installed.
