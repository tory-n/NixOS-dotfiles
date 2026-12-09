local p       = require("conf.programs")
local mainMod = p.mainMod

-- Apps
hl.bind(mainMod .. " + RETURN",               hl.dsp.exec_cmd(p.terminal))
hl.bind(mainMod .. " + F",                    hl.dsp.exec_cmd(p.fileManager))
hl.bind(mainMod .. " + W",                    hl.dsp.exec_cmd(p.browser))
hl.bind(mainMod .. " + SPACE",                hl.dsp.exec_cmd(p.menu))

-- Windows
hl.bind(mainMod .. " + Q",                    hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + Q",            hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + S",                    hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + S",            hl.dsp.window.pseudo())
hl.bind(mainMod .. " + R",                    hl.dsp.layout("togglesplit"))   -- dwindle only
hl.bind(mainMod .. " + C",                    function() hl.dispatch(hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" })) end, { description = "Toggle fullscreen" })

-- Reload config
hl.bind(mainMod .. " + CTRL + R",             hl.dsp.exec_cmd("hyprctl reload"))

-- Screenshots
hl.bind("Print",                              hl.dsp.exec_cmd('grim -g "$(slurp)" - | wl-copy'))
hl.bind(mainMod .. " + Print",                hl.dsp.exec_cmd('grim - | wl-copy'))

-- Focus
hl.bind(mainMod .. " + left",                 hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right",                hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",                   hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",                 hl.dsp.focus({ direction = "down" }))

-- Workspaces: SUPER + [0-9] to switch, 
-- SUPER + SHIFT + [0-9] to move window
for i = 1, 10 do
    local key = i % 10   -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + mouse_down",          hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",            hl.dsp.focus({ workspace = "e-1" }))

-- Mouse drag / resize
hl.bind(mainMod .. " + mouse:272",           hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273",           hl.dsp.window.resize(), { mouse = true })

-- Volume / brightness
hl.bind("XF86AudioRaiseVolume",              hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",              hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",                     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",                  hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",               hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",             hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Media keys (needs playerctl)
hl.bind("XF86AudioNext",                     hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause",                    hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",                     hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",                     hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- hidden workspace
local hidden_ws = "special:hidden"
hl.bind(mainMod .. " + M", function()
    local active = hl.get_active_window()
    if not active then return end

    hl.dispatch(hl.dsp.window.move({
        workspace = "special:minimized", 
        window = active,
        follow = false,
    }))
end)