-- Monitor settings

hl.monitor({
    output   = "eDP-1",
    mode     = "3840x2400@120.00000",
    position = "auto-right",
    scale    = "2",
    supports_wide_color = -1,
})
hl.monitor({
    output   = "eDP-2",
    mode     = "3840x2400@120.00000",
    position = "auto-right",
    scale    = "2",
    supports_wide_color = -1,
})
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto-left",
--    mirror = "eDP-2",
    scale    = "auto",
})
--hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1, mirror = "eDP-2" })
