-- Window rules module for Hyprland Lua config

-- Floating-first: every new window opens floating
hl.window_rule({
    name  = "float-all-windows",
    match = { class = ".*" },
    float = true,
})

-- Floating-first: raise every newly opened window to the top
hl.on("window.open", function(window)
    if window == nil then
        return
    end
    hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top", window = window }))
end)

-- VSCodium transparency (background only)
hl.window_rule({
    match = { class = "codium" },
    opacity = "0.85 override 0.85 override",
})

hl.window_rule({
    match = { class = "VSCodium" },
    opacity = "0.85 override 0.85 override",
})

-- Fix some dragging issues with XWayland
hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})

-- Ignore maximize requests from all apps
hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

-- Smart gaps: remove borders and rounding when single window
hl.window_rule({
    match = { float = false, workspace = "w[tv1]s[false]" },
    border_size = 0,
})

hl.window_rule({
    match = { float = false, workspace = "w[tv1]s[false]" },
    rounding = 0,
})

hl.window_rule({
    match = { float = false, workspace = "f[1]s[false]" },
    border_size = 0,
})

hl.window_rule({
    match = { float = false, workspace = "f[1]s[false]" },
    rounding = 0,
})

-- Firefox transparency (background only) with blur
hl.window_rule({
    match = { class = "firefox" },
    opacity = "0.88 override 0.88 override",
})
