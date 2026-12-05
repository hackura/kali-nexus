# Kali Nexus

A futuristic, lightweight Hyprland desktop for Kali Linux Rolling. Midnight surfaces, cyan/violet accents, translucent panels, smooth motion, a floating dock, a searchable control centre and one-keystroke wallpaper changes.

> **Target:** Kali Rolling with Hyprland 0.57+. The compositor configuration uses the new Lua format (`hyprland.lua`). The default keyboard layout is set to **UK English (gb)** for the Dell Latitude 5400.

## What you get

- **Futuristic desktop:** dark glass panels, cyan accents, rounded windows and a floating dock.
- **Smooth motion:** restrained window, layer and workspace animations; no continuously rotating border effects.
- **Wallpaper studio:** choose or randomize local wallpapers from a menu.
- **Quick control centre:** applications, wallpapers, accent colours, glass/performance mode, audio, network, displays, screenshots and lock screen.
- **Dell keyboard shortcuts:** F10 / Print Screen takes an area screenshot; Shift + F10 starts/stops screen recording when optional `wf-recorder` is installed.
- **Laptop-conscious defaults:** modest one-pass blur, no animated wallpaper, and a performance toggle.
- **Complete runtime dependencies:** includes `hyprland-guiutils` for Hyprland's built-in dialogs.
- **Workspace shortcuts:** Super + 1..9 switches to numbered workspaces, creating them on first use; Super + Shift + 1..9 moves the focused window there.
- **Safer installation:** checks package candidates, backs up existing configuration, and leaves XFCE and the display manager alone.

## Visual palette

| Role | Colour |
| --- | --- |
| Background | `#080d18` |
| Surface | `#111a2b` |
| Cyan accent | `#55e6ff` |
| Violet accent | `#a78bfa` |
| Main text | `#e6f1ff` |
| Muted text | `#8293ad` |

## Install

```bash
sudo apt install git
git clone https://github.com/hackura/kali-nexus.git
cd kali-nexus
chmod +x install.sh scripts/*.sh
./scripts/preflight.sh
./install.sh
```

Run `./scripts/preflight.sh` first for a read-only package check. The installer then checks required package candidates again before making user-level configuration changes. Optional screen recording, fonts, brightness controls, audio mixer and NetworkManager GUI are installed only when available.

Log out and choose **Hyprland** at the login screen. Keep XFCE as a fallback until you have confirmed the new session works on your hardware.

## Wallpapers and appearance

Create `~/Pictures/Wallpapers` and put your own PNG, JPG, JPEG, WEBP or JXL images there.

| Shortcut | Action |
| --- | --- |
| Super + W | Open wallpaper picker |
| Super + Shift + W | Apply a random wallpaper |
| Super + C, then slideshow | Toggle a 5-minute random slideshow |
| Super + Shift + P | Change accent colour |
| Super + F1 | Toggle glass / performance mode |
| Super + C | Open control centre |

## Main shortcuts

| Shortcut | Action |
| --- | --- |
| Print Screen (F10) | Area screenshot |
| Shift + Print Screen (Shift + F10) | Start/stop screen recording |
| Super + Enter | Terminal |
| Super + Space | Application launcher |
| Super + E | File manager |
| Super + Q | Close window |
| Super + Ctrl + L | Lock screen |
| Super + Shift + S | Alternate area screenshot |
| Super + H/J/K/L | Focus windows |
| Super + 1..9 | Switch to workspaces 1..9 (created automatically on first use) |
| Super + Shift + 1..9 | Move focused window to workspace |

See [docs/KEYBINDINGS.md](docs/KEYBINDINGS.md) for the complete list.

## Configuration and troubleshooting

- Main compositor configuration: `config/hypr/hyprland.lua`
- Hyprlock and Hypridle retain their own `.conf` formats.
- Run `./scripts/check-system.sh` for a dependency and config check.
- In a running session, run `hyprctl configerrors` if something does not load.
- For rollback, run `./scripts/uninstall.sh`; packages and personal wallpapers are retained.

## Credits and licensing

Kali Nexus is an original configuration assembled for this repository, inspired by general ideas from the Hyprland dotfiles ecosystem. No other project's configuration or installer is vendored. See [LICENSE](LICENSE).
