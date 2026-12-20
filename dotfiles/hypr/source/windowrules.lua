hl.window_rule({
    match = { class = "^(org.gnome.Calculator)$" },
    float = true,
})

hl.window_rule({
    match = { title = "^(Picture-in-Picture)$" },
    float = true,
    move = "1492 839",
    size = "427 240",
    pin = true,
})

hl.window_rule({
    match = { class = "^(kitty-floating)$" },
    float = true,
})

hl.window_rule({
    match = { class = "^(yazi-popup|barpyr-network)$" },
    float = true,
    size = "(monitor_w*0.9) (monitor_h*0.9)",
    center = true,
})

hl.window_rule({
    match = { fullscreen = true },
    idle_inhibit = "always",
})

hl.window_rule({
    match = { class = "^(file_chooser)$" },
    float = true,
    size = "60% 60%",
    center = true,
})
