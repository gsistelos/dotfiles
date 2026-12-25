local mod = "SUPER"
local dsp = hl.dsp

hl.bind(mod .. " + T",         dsp.exec_cmd("GTK_IM_MODULE=simple ghostty"),   { description = "Open Ghostty"        })
hl.bind(mod .. " + B",         dsp.exec_cmd("firefox"),                        { description = "Open Firefox"        })
hl.bind(mod .. " + S",         dsp.exec_cmd('grim -g "$(slurp)" - | wl-copy'), { description = "Take a screenshot"   })
hl.bind(mod .. " + Q",         dsp.window.close(),                             { description = "Close active window" })
hl.bind(mod .. " + SHIFT + Q", dsp.exit(),                                     { description = "Exit Hyprland"       })

hl.bind(mod .. " + H", dsp.focus({ direction = "left"  }), { description = "Move focus left"  })
hl.bind(mod .. " + J", dsp.focus({ direction = "down"  }), { description = "Move focus down"  })
hl.bind(mod .. " + K", dsp.focus({ direction = "up"    }), { description = "Move focus up"    })
hl.bind(mod .. " + L", dsp.focus({ direction = "right" }), { description = "Move focus right" })

hl.bind(mod .. " + SHIFT + H", dsp.window.move({ direction = "left"  }), { description = "Move active window left"  })
hl.bind(mod .. " + SHIFT + J", dsp.window.move({ direction = "down"  }), { description = "Move active window down"  })
hl.bind(mod .. " + SHIFT + K", dsp.window.move({ direction = "up"    }), { description = "Move active window up"    })
hl.bind(mod .. " + SHIFT + L", dsp.window.move({ direction = "right" }), { description = "Move active window right" })

for workspace = 1, 10 do
    local key = workspace % 10
    hl.bind(mod .. " + "         .. key, dsp.focus({       workspace = workspace }), { description = "Switch to workspace "             .. workspace })
    hl.bind(mod .. " + SHIFT + " .. key, dsp.window.move({ workspace = workspace }), { description = "Move active window to workspace " .. workspace })
end

hl.bind(mod .. " + mouse_down", dsp.focus({ workspace = "e+1" }), { description = "Switch to next workspace"     })
hl.bind(mod .. " + mouse_up",   dsp.focus({ workspace = "e-1" }), { description = "Switch to previous workspace" })

hl.bind(mod .. " + mouse:272",  dsp.window.drag(),   { mouse = true, description = "Drag window"   })
hl.bind(mod .. " + mouse:273",  dsp.window.resize(), { mouse = true, description = "Resize window" })
