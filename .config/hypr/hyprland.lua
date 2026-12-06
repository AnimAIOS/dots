-- Hyprland Lua config — Hyprland 0.55+
-- Main entry point. Splits config into modules via require().

-- ── Autostart ────────────────────────────────────────────────
hl.on("hyprland.start", function()
    hl.exec_cmd("vibepanel")
    hl.exec_cmd("hyprshell run")
    hl.exec_cmd("hypridle") --systemd managed
--    hl.exec_cmd("crystal-dock") -- systemd managed
    hl.exec_cmd("qbittorrent")
    hl.exec_cmd("openrgb --startminimized")
--    hl.exec_cmd("easyeffects -w --service-mode")
	hl.exec_cmd('hiddify')
	hl.exec_cmd('hyprshell')
	hl.exec_cmd('foot -s')
end)

-- ── Environment ──────────────────────────────────────────────
hl.env("XCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "oreo_spark_blue_cursors")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("QT_QPA_PLATFORMTHEME", "kvantum")
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("GTK_THEME", "Sweet:dark")

hl.config({
    general = {
        gaps_in  = 8,
        gaps_out = 12,

        border_size = 2,

        col = {
            active_border   = { colors = {"rgba(33ccffee)", "rgba(00ff99ee)"}, angle = 45 },
            inactive_border = "rgba(595959aa)",
        },

        layout = "dwindle",

        extend_border_grab_area = true,
        hover_icon_on_border   = true,

        -- Floating-first spacing: keep floating windows apart from edges
        float_gaps = 10,

        -- HyprMod GUI settings (from hyprland-gui.conf)
        allow_tearing = true,
        resize_on_border = true,
        snap = {
            enabled      = true,
            respect_gaps = true,
        },
    },
})

-- ── Decoration: Blur + Rounding + Shadows + Opacity ──────────
hl.config({
    decoration = {
        rounding       = 12,
        rounding_power = 2,

        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = true,
            range        = 8,
            render_power = 3,
            color        = 0xaa1a1a1a,
            offset       = { 0, 0 },
            scale        = 1.0,
            sharp        = false,
        },

        -- Soft accent glow for the floating vibe
        glow = {
            enabled         = true,
            range           = 12,
            render_power    = 3,
            color           = "rgba(33ccffee)",
            color_inactive  = "rgba(00000000)",
        },

        blur = {
            enabled            = true,
            size               = 8,
            passes             = 3,
            new_optimizations  = true,
            xray               = false,
            vibrancy           = 0.1696,
        },
    },
})

-- ── Animations ────────────────────────────────────────────────
-- Custom bezier curves
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })

-- Custom spring
hl.curve("easy",           { type = "spring", mass = 1, stiffness = 71.2633, dampening = 15.8273644 })

-- Animation tree
hl.animation({ leaf = "global",        enabled = true,  speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true,  speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "borderangle",   enabled = true,  speed = 5.39, bezier = "easeOutQuint", style = "loop" })
hl.animation({ leaf = "windows",       enabled = true,  speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 4.1,  spring = "easy",         style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "windowsMove",   enabled = true,  speed = 4.79, spring = "easy" })
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true,  speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "fadeSwitch",    enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "fadeShadow",    enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "fadeDim",       enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 6,    bezier = "easeOutQuint", style = "slidefade 20%" })
hl.animation({ leaf = "workspacesIn",  enabled = true,  speed = 6,    bezier = "easeOutQuint", style = "slidefade 20%" })
hl.animation({ leaf = "workspacesOut", enabled = true,  speed = 6,    bezier = "easeOutQuint", style = "slidefade 20%" })
hl.animation({ leaf = "specialWorkspace",    enabled = true, speed = 6, bezier = "easeOutQuint", style = "slidevert 20%" })
hl.animation({ leaf = "specialWorkspaceIn",  enabled = true, speed = 6, bezier = "easeOutQuint", style = "slidevert 20%" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 6, bezier = "easeOutQuint", style = "slidevert 20%" })
hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 7,    bezier = "quick" })

-- ── Layouts ──────────────────────────────────────────────────
-- Floating-first setup: dwindle is only a fallback for the rare
-- window you toggle back to tiled (Alt+V).
hl.config({
    dwindle = {
        force_split          = 0,
        preserve_split       = true,
        smart_split          = false,
        smart_resizing       = true,
        special_scale_factor = 0.8,
        split_width_multiplier = 1.0,
        use_active_for_splits  = true,
        default_split_ratio    = 1.0,
    },
})

hl.config({
    master = {
        allow_small_split          = false,
        special_scale_factor       = 0.8,
        mfact                      = 0.55,
        new_on_top                 = false,
        orientation                = "left",
        slave_count_for_center_master = 2,
    },
})

-- ── Misc ─────────────────────────────────────────────────────
hl.config({
    misc = {
        disable_hyprland_logo     = true,
        disable_splash_rendering  = true,
        vrr                       = 0,
        mouse_move_enables_dpms   = false,
        key_press_enables_dpms    = false,
        layers_hog_keyboard_focus = true,
        focus_on_activate         = false,
        mouse_move_focuses_monitor = true,
        animate_manual_resizes    = true,
        animate_mouse_windowdragging = true,

        -- Keep freshly opened floating windows on-screen
        new_float_force_onscreen  = true,
        float_force_onscreen      = true,
    },
})

-- ── Ecosystem ─────────────────────────────────────────────────
hl.config({
    ecosystem = {
        no_donation_nag = true,
    },
})

-- ── Input ────────────────────────────────────────────────────
hl.config({
    input = {
        kb_layout  = "us,ru",
        kb_variant = "",
        kb_model   = "",
        kb_options = "grp:alt_shift_toggle",

        repeat_rate = 25,
        repeat_delay = 600,

        follow_mouse            = 1,
        mouse_refocus           = true,
        float_switch_override_focus = 1,

        sensitivity = 0,

        -- HyprMod GUI settings
        accel_profile = "adaptive",

        touchpad = {
            disable_while_typing = true,
            scroll_factor        = 1.0,
            tap_to_click         = true,
            natural_scroll       = false,
        },
    },
})

-- ── Binds config ─────────────────────────────────────────────
hl.config({
    binds = {
        drag_threshold = 10,
    },
})

-- ── Smart Gaps ───────────────────────────────────────────────
-- Remove gaps and borders when only one window is visible
hl.workspace_rule({ workspace = "w[tv1]s[false]", gaps_out = 0, gaps_in = 0 })
hl.workspace_rule({ workspace = "f[1]s[false]",    gaps_out = 0, gaps_in = 0 })

-- ── Load modules ─────────────────────────────────────────────
require("keybinds")
require("window_rules")
require("window_geometry")
require("raise_on_focus")
require("layer_rules")
