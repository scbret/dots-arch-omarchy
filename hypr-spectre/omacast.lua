-- Written by hand following `omacast setup hyprland` (its conflict check is text-based).
-- Alt+Space is freed from dictation by hl.unbind in bindings.lua.
o.bind("ALT + SPACE", "omacast launcher", hl.dsp.global("omacast:toggle"), { submap_universal = true })
hl.define_submap("omacast", function()
  hl.bind("SUPER + F24", hl.dsp.no_op()) -- a submap needs one bind to exist
end)
hl.layer_rule({ match = { namespace = "^omacast$" }, blur = true, ignore_alpha = 0.3 })

-- Emoji & Symbols picker (per the omacast README). Takes over Super+Ctrl+Space,
-- which is Omarchy's background switcher by default.
hl.unbind("SUPER + CTRL + SPACE")
o.bind("SUPER + CTRL + SPACE", "omacast emoji", hl.dsp.global("omacast:emoji"), { submap_universal = true })
