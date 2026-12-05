# Kali Nexus

A lightweight, futuristic Hyprland desktop setup for Kali Linux. Kali Nexus uses a midnight palette, cyan/violet accents, translucent-looking panels, rounded corners and restrained animations without requiring a heavy desktop shell.

> **Status:** Initial configuration release. It has not yet been tested on your specific hardware. The installer checks package availability and backs up existing configuration before copying anything.

## Design goals

- **Lightweight first:** Hyprland, Waybar, Wofi and Kitty; no heavyweight desktop shell.
- **Familiar controls:** application launcher, status bar, workspaces, volume/brightness controls and common keyboard shortcuts.
- **Safe installation:** existing configuration folders are backed up under `~/.local/share/kali-nexus/backups/`.
- **XFCE remains available:** this setup does not uninstall or replace XFCE. Choose the Hyprland session at the login screen when available.
- **Easy rollback:** run `./scripts/uninstall.sh` from this repository to restore the most recent backup.

## Preview palette

| Role | Colour |
| --- | --- |
| Background | `#080d18` |
| Surface | `#111a2b` |
| Cyan accent | `#55e6ff` |
| Violet accent | `#a78bfa` |
| Main text | `#e6f1ff` |
| Muted text | `#8293ad` |

## Components

- Hyprland compositor and keybindings
- Waybar status bar and floating bottom dock
- Wofi application launcher and lightweight control-centre menu
- Wofi application launcher
- Kitty terminal theme
- Hyprlock lock screen
- Hypridle idle management
- Mako notifications
- Swaybg solid-colour fallback background
- Install and rollback scripts

## Requirements

- Kali Linux with working system updates and a supported Wayland/Hyprland package set.
- A graphics driver that supports the installed Hyprland version.
- At least 4 GB RAM is a practical minimum; 8 GB or more is preferable.
- A working display/login manager. Keep your existing XFCE session as a fallback.

Hyprland availability varies by Kali release and repository state. Nexus deliberately does **not** add third-party repositories or force a Debian backports source. If your configured Kali repositories do not provide Hyprland, the installer stops before changing your desktop configuration.

## Installation

Clone the repository:

```bash
git clone https://github.com/hackura/kali-nexus.git
cd kali-nexus
```

Review the installer, then run:

```bash
chmod +x install.sh scripts/*.sh
./install.sh
```

The installer requests sudo only for package installation. It backs up existing Nexus-managed configuration directories before installing the new files.

Log out and select **Hyprland** from your login screen's session menu. If no Hyprland session appears after installation, reboot once and check your display manager's session list.

## Keyboard shortcuts

| Shortcut | Action |
| --- | --- |
| `Super + Enter` | Open Kitty |
| `Super + Space` | Open application launcher |
| `Super + Q` | Close focused window |
| `Super + M` | Exit Hyprland |
| `Super + E` | Open file manager |
| `Super + V` | Toggle floating |
| `Super + F` | Toggle fullscreen |
| `Super + 1..9` | Switch workspace |
| `Super + Shift + 1..9` | Move window to workspace |
| `Super + H/J/K/L` | Move focus |
| `Super + Shift + H/J/K/L` | Move window |
| `Super + L` | Lock screen |
| `Print` | Select screenshot area |

The modifier is the Windows/Super key.

## Configuration

Edit files under `config/` and copy/re-run the installer, or manually copy the relevant directory into `~/.config/`. The main Hyprland configuration is `config/hypr/hyprland.conf`.

The default configuration is intentionally conservative: no forced blur, no excessive animations, and a solid dark background. You can enable blur and increase animation effects later if your graphics hardware handles them well.

## Rollback

From the cloned repository:

```bash
./scripts/uninstall.sh
```

The rollback script restores the newest backup it finds for each managed configuration directory. It does not remove packages, delete your personal files, or uninstall XFCE.

## Troubleshooting

- **Hyprland is missing from the login menu:** confirm the package installed and check that your display manager supports Wayland sessions.
- **Black screen or graphics issue:** switch back to XFCE from the login screen (or use a TTY with `Ctrl+Alt+F3`) and review `~/.local/share/hyprland/` logs where available.
- **No Wi-Fi tray icon:** NetworkManager must be running; the network applet is optional.
- **No sound/brightness controls:** install/enable PipeWire or PulseAudio and ensure your user has access to the relevant device interfaces.
- **Missing icons:** install a Nerd Font and an icon theme, then log out and back in.

## Credits and licensing

Kali Nexus is an original configuration assembled for this repository. It takes general inspiration from the wider Hyprland dotfiles ecosystem; it does not vendor another project's configuration or installation scripts. See [LICENSE](LICENSE).

Hyprland and the other desktop components remain the work of their respective upstream projects.