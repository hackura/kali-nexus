-- KALI NEXUS // Hyprland 0.57+ Lua configuration
-- Midnight glass styling with laptop-conscious defaults.

hl.env("XCURSOR_SIZE", "24")
hl.env("GDK_BACKEND", "wayland,x11")
hl.env("MOZ_ENABLE_WAYLAND", "1")

hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })

hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 9,
        border_size = 2,
        layout = "dwindle",
        resize_on_border = true,
        col = {
            active_border = "0xff55e6ff",
            inactive_border = "0x6652617a",
        },
    },
    decoration = {
        rounding = 12,
        active_opacity = 0.97,
        inactive_opacity = 0.91,
        blur = {
            enabled = true,
            size = 4,
            passes = 1,
            new_optimizations = true,
            xray = true,
        },
        shadow = {
            enabled = true,
            range = 8,
            render_power = 2,
            color = "0x55000000",
        },
    },
    input = {
        kb_layout = "gb",
        follow_mouse = 1,
        sensitivity = 0,
        touchpad = {
            natural_scroll = true,
            tap_to_click = true,
            disable_while_typing = true,
        },
    },
    dwindle = { preserve_split = true },
    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
    },
})

hl.curve("nexus", { type = "bezier", points = { { 0.16, 1.0 }, { 0.3, 1.0 } } })
hl.animation({ leaf = "global", enabled = true, speed = 6, bezier = "nexus" })
hl.animation({ leaf = "windows", enabled = true, speed = 5, bezier = "nexus", style = "popin 88%" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 7, bezier = "nexus", style = "slidefade 18%" })
hl.animation({ leaf = "layers", enabled = true, speed = 5, bezier = "nexus", style = "fade" })
hl.animation({ leaf = "fade", enabled = true, speed = 4, bezier = "nexus" })
hl.animation({ leaf = "border", enabled = true, speed = 8, bezier = "nexus" })

-- Preserve the selected effects mode across Hyprland reloads and logins.
local state_home = os.getenv("XDG_STATE_HOME") or (os.getenv("HOME") .. "/.local/state")
local effects_file = io.open(state_home .. "/kali-nexus/effects-mode", "r")
local effects_mode = effects_file and effects_file:read("*l") or "glass"
if effects_file then effects_file:close() end

if effects_mode == "performance" then
    hl.animation({ leaf = "global", enabled = false })
    hl.animation({ leaf = "windows", enabled = false })
    hl.animation({ leaf = "workspaces", enabled = false })
    hl.animation({ leaf = "layers", enabled = false })
    hl.animation({ leaf = "fade", enabled = false })
    hl.animation({ leaf = "border", enabled = false })
    hl.config({ decoration = { blur = { enabled = false }, shadow = { enabled = false } } })
end

hl.window_rule({
    match = { class = "^pavucontrol$" },
    float = true,
    center = true,
})

-- Frost the translucent panels and launcher for a real glass effect.
hl.layer_rule({ match = { namespace = "waybar" }, blur = true, ignore_alpha = 0.18 })
hl.layer_rule({ match = { namespace = "wofi" }, blur = true, ignore_alpha = 0.12 })

hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("waybar -c ~/.config/waybar/dock.jsonc -s ~/.config/waybar/dock.css")
    hl.exec_cmd("mako")
    hl.exec_cmd("bash ~/.config/hypr/scripts/wallpaper-start.sh")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("sh -c 'command -v hyprpolkitagent >/dev/null 2>&1 && hyprpolkitagent'")
end)

hl.bind("SUPER + Return", hl.dsp.exec_cmd("kitty"))
hl.bind("SUPER + space", hl.dsp.exec_cmd("wofi --show drun"))
hl.bind("SUPER + C", hl.dsp.exec_cmd("bash ~/.config/hypr/scripts/control-center.sh"))
hl.bind("SUPER + E", hl.dsp.exec_cmd("thunar"))
hl.bind("SUPER + W", hl.dsp.exec_cmd("bash ~/.config/hypr/scripts/wallpaper-picker.sh"))
hl.bind("SUPER + SHIFT + W", hl.dsp.exec_cmd("bash ~/.config/hypr/scripts/wallpaper-random.sh"))
hl.bind("SUPER + SHIFT + P", hl.dsp.exec_cmd("bash ~/.config/hypr/scripts/accent-switcher.sh"))
hl.bind("SUPER + F1", hl.dsp.exec_cmd("bash ~/.config/hypr/scripts/effects-toggle.sh"))
-- Dell Latitude UK keyboard: Print Screen is the dedicated F10 key.
hl.bind("Print", hl.dsp.exec_cmd("bash ~/.config/hypr/scripts/screenshot.sh"))
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("bash ~/.config/hypr/scripts/screen-record.sh"))
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("bash ~/.config/hypr/scripts/screenshot.sh"))
hl.bind("SUPER + CTRL + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind("SUPER + SHIFT + R", hl.dsp.reload_config())
hl.bind("SUPER + Q", hl.dsp.window.close())
hl.bind("SUPER + M", hl.dsp.exit())
hl.bind("SUPER + V", hl.dsp.window.float())
hl.bind("SUPER + F", hl.dsp.window.fullscreen())
hl.bind("SUPER + Tab", hl.dsp.window.cycle_next())

hl.bind("SUPER + H", hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + J", hl.dsp.focus({ direction = "down" }))
hl.bind("SUPER + K", hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + L", hl.dsp.focus({ direction = "right" }))
hl.bind("SUPER + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind("SUPER + SHIFT + J", hl.dsp.window.move({ direction = "down" }))
hl.bind("SUPER + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind("SUPER + SHIFT + L", hl.dsp.window.move({ direction = "right" }))

-- Super + 1..9 switches to workspaces 1..9.
-- A numbered workspace is created automatically the first time it is selected.
-- Super + Shift + 1..9 sends the focused window to that workspace.
for i = 1, 9 do
    hl.bind("SUPER + " .. i, hl.dsp.focus({ workspace = i }))
    hl.bind("SUPER + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("bash ~/.config/hypr/scripts/volume.sh up"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("bash ~/.config/hypr/scripts/volume.sh down"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("bash ~/.config/hypr/scripts/volume.sh mute"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("bash ~/.config/hypr/scripts/brightness.sh up"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("bash ~/.config/hypr/scripts/brightness.sh down"))
