hl.window_rule({
	name = "qalc-float",
	match = { title = "^qalc$", class = "kitty" },
	float = true,
	size = { "(monitor_w*0.25)", "(monitor_w*0.25)" },
})

hl.window_rule({
	name = "qalc-float",
	match = { title = "^qalc$", class = "^qalc$" },
	float = true,
	size = { "(monitor_w*0.25)", "(monitor_w*0.25)" },
})
hl.window_rule({
	match = { class = "dev.noctalia.Noctalia" },
	float = true,
	size = { 1080, 920 },
})
hl.layer_rule({
	name = "noctalia",
	match = {
		namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
	},
	no_anim = true,
	ignore_alpha = 0.5,
	blur = true,
	blur_popups = true,
})
hl.window_rule({
	name = "yazi-picker",
	match = { title = "^filepicker$" },
	float = true,
	size = { "(monitor_w*0.6)", "(monitor_h*0.7)" },
	stay_focused = true, -- keeps focus locked on it until closed/quit
	dim_around = true, -- optional: dims everything behind it like a
})
