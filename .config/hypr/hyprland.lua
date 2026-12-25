require("binds")
require("style")

hl.monitor({ output = "DP-2", mode = "1920x1080@165.00Hz", position = "-1920x0", scale = 1 })
hl.monitor({ output = "DP-3", mode = "1920x1080@300.00Hz", position = "0x0",     scale = 1 })

hl.config({
    input = {
        kb_layout     = "us",
        kb_variant    = "intl",
        sensitivity   = 0.25,
        accel_profile = "flat",
    },
})
