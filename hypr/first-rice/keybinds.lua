------------------
---- KEYBINDS ----
------------------

-- Documentation at https://wiki.hypr.land/Configuring/Basics/Binds/

require("first-rice.programs")
local workspacerules = require("first-rice.workspacerules")

local mainMod = "SUPER" -- Sets "Windows" key as main modifier
local copilot = "SUPER + SHIFT + code:201" -- Sets "SUPER + SHIFT + F23" to "copilot"
local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close())

--printCurrentWorkspace = hl.notification.create({ text="woah", timeout=3000, color="rgb(ff1ea3)" })


-------------------
---- Functions ----
-------------------

local function moveWorkspace(ws, f)
    local cws = hl.get_active_workspace()
    local windows = hl.get_windows({ workspace = cws })

    for _,w in pairs(windows) do
        hl.dispatch(
            hl.dsp.window.move({
                window = w ,
                workspace = ws ,
                follow = f
            })
        )
    end
end


----------------------
---- Applications ----
----------------------
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd(browser)) -- Open the browser
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal)) -- Open the terminal
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("kitty bluetui")) -- Open the bluetooth menu in Kitty
hl.bind(mainMod .. " + I", hl.dsp.exec_cmd("kitty impala")) -- Open the internet menu in Kitty
hl.bind(mainMod .. " + Z", hl.dsp.exec_cmd("pavucontrol")) -- Open the volume mixer
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("kitty yazi")) -- Open Yazi
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd("kitty fetch")) -- Open Fetch
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd("spotify")) -- Open Spotify
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("mullvad-exclude vesktop")) -- Open Discord
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("steam")) -- Open Steam
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd("obsidian")) -- Open Obsidian
hl.bind(copilot, hl.dsp.exec_cmd("rofi -show combi -modes combi -combi-modes 'window,drun'")) -- Open Rofi
hl.bind("menu", hl.dsp.exec_cmd("rofi -show combi -modes combi -combi-modes 'window,drun'")) -- Open Rofi on Razer Blackwidow V3

hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock")) -- Lock the computer


-- closeWindowBind:set_enabled(false)
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))


-----------------
---- Windows ----
-----------------

hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit")) -- dwindle only
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" })) -- Toggle floating
-- hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + A", hl.dsp.window.fullscreen({"maximized", "toggle"})) -- Toggle fullscreen

hl.bind(mainMod .. " + K", function ()
	workspacerules.toggleGaps() -- Toggle gaps between windows for the current workspace
end)

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))


--------------------
---- Workspaces ----
--------------------

-- Switch focus between tiled and floating windows
hl.bind("SUPER + space", function()
    hl.dispatch(hl.dsp.window.cycle_next({
        floating = not hl.get_active_window().floating
    }))
end)

-- Workspace switcher with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
-- Move active workspace to a different workspace with mainMod + ALT + [0-9]
-- Move current workspace to a different workspace with mainMod + ALT + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0

    -- Switch to workspace i
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))

    -- Move focused window to workspace i
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))

    -- Move all windows in current workspace to workspace i, and focus that workspace
    hl.bind(mainMod .. " + ALT + " .. key, function()
	moveWorkspace(i, true)
    end)

    -- Move all windows in the current workspace to workspace i, and dont focus that workspace
    hl.bind(mainMod .. " + ALT + SHIFT + " .. key, function()
	moveWorkspace(i, false)
    end)

end

-- Move workspaces to different monitors with mainMod + CTRL + arrow keys
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.workspace.move({ monitor = "-1" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.workspace.move({ monitor = "+1" }))
-- Cycle workspaces with mainMod + CTRL + arrow keys
hl.bind(mainMod .. " + CTRL + left", hl.dsp.focus({ workspace = "m-1" }))
hl.bind(mainMod .. " + CTRL + right", hl.dsp.focus({ workspace = "m+1" }))

-- Example special workspace (scratchpad)
-- hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
-- hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll wheel
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_down",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + RMB **OR** mainMod + CTRL + LMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
hl.bind(mainMod .. " + CTRL + mouse:272", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 2%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%-"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true })

-- Multimedia keys for music
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"))
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"))

-- Set mainMod + \ to run "playerctl stop" for when music playback breaks
hl.bind(mainMod .. " + backslash", hl.dsp.exec_cmd("playerctl stop"))

-- Laptop multimedia keys for LCD brightness
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -d intel_backlight set 5%+"),		{ locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -d intel_backlight set 5%-"),		{ locked = true, repeating = true })
hl.bind("SHIFT + XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -d intel_backlight set 10%+"),	{ locked = true, repeating = true })
hl.bind("SHIFT + XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -d intel_backlight set 10%-"),	{ locked = true, repeating = true })
hl.bind("CTRL + XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -d intel_backlight set 100%"),	{ locked = true, repeating = true })
hl.bind("CTRL + XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -d intel_backlight set 0%"),	{ locked = true, repeating = true })
hl.bind("ALT + XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -d intel_backlight set 1%+"),	{ locked = true, repeating = true })
hl.bind("ALT + XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -d intel_backlight set 1%-"),	{ locked = true, repeating = true })


------------------------
---- HyprQuickFrame ----
------------------------

-- Opens HyprQuickFrame - Decided on-the-fly whether to Edit, Save, or Copy
--hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("quickshell -c HyprQuickFrame -n"))

-- Pre-selects the "window" mode (options: region, window), and copies to clipboard
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("env HQF_MODE=window HQF_ACTION=temp quickshell -c HyprQuickFrame -n"))

-- Pre-selects the "temp" action (options: temp, edit, share) natively
--hl.bind(mainMod .. " + SHIFT + C", hl.dsp.exec_cmd("env HQF_ACTION=temp quickshell -c HyprQuickFrame -n"))
hl.bind("Print", hl.dsp.exec_cmd("env HQF_ACTION=temp quickshell -c HyprQuickFrame -n"))


