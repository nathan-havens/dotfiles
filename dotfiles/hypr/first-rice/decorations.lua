---------------------
---- Decorations ----
---------------------

-- Documentation at https://wiki.hypr.land/Configuring/Basics/Variables/#general

hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 10,

        border_size = 0,

        col = {
	    -- active_border   = { colors = {"rgba(33ccffee)", "rgba(00ff99ee)"}, angle = 45 },
	    active_border   = "rgba(eeeeeeaa)",
            inactive_border = "rgba(aaaaaaaa)",
        },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = false,

        -- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        rounding       = 10,
        rounding_power = 2,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 0.8,

        shadow = {
            enabled      = false,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a,
        },

        blur = {
            enabled	= true, 
            size	= 4,
            passes	= 2,

            variant	= "haze",
        },
    },

    animations = {
        enabled = true,
    },
})
