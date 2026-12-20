-- What ambxst's hyprland.lua gave us, minus the ambxst calls.

hl.on("hyprland.start", function()
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("barpyr")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
    hl.exec_cmd("sleep 1 && setwall") -- restore last wallpaper + colors
end)

hl.config({
    general = {
        gaps_in = 2,
        gaps_out = 4,
        border_size = 2,
        col = {
            active_border = "rgb(ffb3ae)",
            inactive_border = "rgb(302625)",
        },
        layout = "dwindle",
    },
    misc = {
        allow_session_lock_restore = true,
    },
    decoration = {
        rounding = 16,
        shadow = { enabled = true, range = 8, color = "rgba(00000080)" },
        blur = { enabled = true, size = 4, passes = 2 },
    },
})

local matugen = loadfile(os.getenv("HOME") .. "/.cache/matugen/hyprland.lua")
if matugen then matugen() end

-- Wallpaper / launcher
hl.bind("SUPER + COMMA", hl.dsp.global("barpyr:wallpaper"))
hl.bind("SUPER + a", hl.dsp.global("barpyr:launcher"))
hl.bind("SUPER + ESCAPE", hl.dsp.global("barpyr:session"))
hl.bind("SUPER + V", hl.dsp.global("barpyr:clipboard"))
hl.bind("SUPER + N", hl.dsp.global("barpyr:wifi"))

-- Screenshots
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("shot region"))
hl.bind("Print", hl.dsp.exec_cmd("shot screen"))
hl.bind("SUPER + Print", hl.dsp.exec_cmd("shot window"))
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("shot all"))

-- Lock + scratchpad
hl.bind("SUPER + Q", hl.dsp.exec_cmd("loginctl lock-session"))
hl.bind("SUPER + SHIFT + V", hl.dsp.workspace.toggle_special(""))
hl.bind("SUPER + ALT + V", hl.dsp.window.move({ workspace = "special" }))
hl.bind("switch:Lid Switch", hl.dsp.exec_cmd("loginctl lock-session"), { locked = true })

-- Media
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"))
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"))
hl.bind("XF86AudioMedia", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioStop", hl.dsp.exec_cmd("playerctl stop"), { locked = true })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 10%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 10%-"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })

-- Brightness
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"), { locked = true, repeating = true })
