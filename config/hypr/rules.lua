---@diagnostic disable: undefined-global

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

for i = 1, 5 do
	hl.workspace_rule({
		workspace = tostring(i),
		persistent = true,
	})
end

hl.config({
	xwayland = {
		force_zero_scaling = true,
	},
})

hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})

hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	no_focus = true,
})

hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },
	move = "20 monitor_h-120",
	float = true,
})

hl.window_rule({
	name = "btop-float",
	match = { class = "^btop-float$" },
	float = true,
	size = { "(monitor_w*0.9)", "(monitor_h*0.8)" },
	center = true,
	stay_focused = true,
})

-- WS 1: Terminal
hl.window_rule({
	name = "kitty-ws1",
	match = { class = "^(kitty)$" },
	workspace = "1",
})

-- WS 2: Browser
hl.window_rule({
	name = "brave-ws2",
	match = { class = "^(brave-origin|brave-browser)$" },
	workspace = "2",
})

hl.window_rule({
	name = "nemo-ws2",
	match = { class = "^(nemo)$" },
	workspace = "2",
})

-- WS 3: Editing
hl.window_rule({
	name = "kdenlive-ws3",
	match = { class = "^(org\\.kde\\.kdenlive)$" },
	workspace = "3",
})

hl.window_rule({
	name = "inkscape-ws3",
	match = { class = "^(org\\.inkscape\\.Inkscape)$" },
	workspace = "3",
})

hl.window_rule({
	name = "audacity-ws3",
	match = { class = "^([Aa]udacity4)$" },
	workspace = "3",
})

hl.window_rule({
	name = "lmms-ws3",
	match = { class = "^(lmms)$" },
	workspace = "3",
})

-- WS 4: Gaming
hl.window_rule({
	name = "waydroid-ws4",
	match = { class = "^([Ww]aydroid.*)$" },
	workspace = "4",
})

hl.window_rule({
	name = "sober-ws4",
	match = { class = "^(org\\.vinegarhq\\.Sober)$" },
	workspace = "4",
})

-- WS 5: Recording & Streaming
hl.window_rule({
	name = "obs-ws5",
	match = { class = "^(com\\.obsproject\\.Studio)$" },
	workspace = "5",
})
