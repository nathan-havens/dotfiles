hl.window_rule({
    name = "vesktop-no-idle-inhibit",
    match = { class = "^(vesktop)$" },
    idle_inhibit = "none",
})
hl.window_rule({
    name = "minecraft-main-monitor",
    match = { class = "com.mojang.minecraft" },
    monitor = "DP-1",  -- replace with your main monitor's name
})
hl.window_rule({
    name = "minecraft-main-monitor",
    match = { class = "com.mojang.minecraft" },
    monitor = "DP-2",  -- replace with your main monitor's name
})
