local vars = require("vars")

-- // Monitors
hl.monitor({ output = "DP-1", mode = "3840x2160@160", position = "0x0", scale = 1, supports_wide_color = -1 })
hl.monitor({ output = "DP-2", mode = "3840x2160@160", position = "3840x0", scale = 1, supports_wide_color = -1 })

-- // Binds
-- Shell & Tools
hl.bind(vars.mainMod .. " + SUPER_L", hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"), { release = true }) -- Open Launcher
hl.bind("PRINT", hl.dsp.exec_cmd("noctalia msg screenshot-region")) -- Screenshot
hl.bind(vars.mainMod .. " + PRINT", hl.dsp.exec_cmd("noctalia msg plugin noctalia/screen_recorder:service all toggle"))

-- App Shortcuts
hl.bind(vars.mainMod .. " + T", hl.dsp.exec_cmd("alacritty"))
hl.bind(vars.mainMod .. " + E", hl.dsp.exec_cmd("luciole"))
hl.bind(vars.mainMod .. " + B", hl.dsp.exec_cmd("firefox"))

-- Media keys
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("noctalia msg volume-up"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("noctalia msg volume-down"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("noctalia msg volume-mute"))
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("noctalia msg mic-mute"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("noctalia msg brightness-up"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("noctalia msg brightness-down"))

-- // Autostart
hl.on("hyprland.start", function()
	-- Virtual Mic Setup
	hl.exec_cmd("pactl load-module module-null-sink media.class=Audio/Source/Virtual sink_name=VirtualMic channel_map=front-left,front-right") -- Create Virtual Mic Nodes
	hl.exec_cmd("pw-jack carla -n ~/.audio-setup/carla-main.carxp") -- Start Audio Filtering
	hl.exec_cmd("qpwgraph ~/.audio-setup/patchbay-main.qpwgraph") -- Connect Nodes

	-- Shell
	hl.exec_cmd("noctalia")
	hl.exec_cmd("systemctl --user start hypridle")
	hl.exec_cmd("streamcontroller -b")
	hl.exec_cmd("openrgb --startminimized -p Main.orp")
end)
