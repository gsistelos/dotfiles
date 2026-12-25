local theme = require("themes.canti")

hl.config({
    general = {
        border_size = 2,
        gaps_in     = 5,
        gaps_out    = 8,

        col = {
            active_border   = theme.border,
            inactive_border = theme.inactive,
        },

        layout = "master",
    },
    decoration = { rounding = 3   },
    animations = { enabled = true },
})
