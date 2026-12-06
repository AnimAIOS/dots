-- Keybinds module for Hyprland Lua config

local mainMod = "ALT"

-- ── Workspace switching (named workspaces A-L) ───────────────
local workspace_names = {"A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L"}
-- Key names for number row: 1-9 are "1"-"9", 10="0", 11="minus", 12="equal"
local key_names = {"1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "minus", "equal"}

for i, name in ipairs(workspace_names) do
    local key = key_names[i]
    -- Switch to workspace
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = "name:" .. name }))
    -- Move active window to workspace (follow = true moves the window and follows it)
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = "name:" .. name, follow = true }))
end

-- ── Application launchers ────────────────────────────────────
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd("footclient"))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + F4", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch exit"))
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("Telegram"))
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd("nautilus"))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("hyprlauncher"))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("chromium-browser-unstable"))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("chromium-browser-unstable"))
hl.bind(mainMod .. " + G", hl.dsp.exec_cmd("chromium-browser-unstable --app=https://www.google.com?udm=50"))
hl.bind(mainMod .. " + Y", hl.dsp.exec_cmd("chromium-browser-unstable --app=https://www.youtube.com"))
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("chromium-browser-unstable --app=https://open.spotify.com"))
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))

-- ── Window cycling ───────────────────────────────────────────
-- Retired: delegated to hyprshell switch (Alt+Tab, modifier "alt"/key "Tab").
-- NOTE: this dropped Alt+Shift+Tab (backward cycle); hyprshell has no Shift variant.
hl.bind(mainMod .. " + Tab",         hl.dsp.window.cycle_next())
hl.bind(mainMod .. " + SHIFT + Tab", hl.dsp.window.cycle_next({ prev = true }))

-- ── Screenshots ──────────────────────────────────────────────
-- Shift+Print: full screen
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("grim - | tee ~/Pictures/Screenshots/$(date +%Y%m%d_%H%M%S).png | wl-copy --type image/png"))
-- Print: area selection (default)
hl.bind("Print", hl.dsp.exec_cmd("grim -g \"$(slurp)\" - | tee ~/Pictures/Screenshots/$(date +%Y%m%d_%H%M%S).png | wl-copy --type image/png"))
-- Ctrl+Print: active window
hl.bind("CTRL + Print", hl.dsp.exec_cmd("grim -g \"$(hyprctl activewindow -j | jq -r '\"\\(.at[0]),\\(.at[1]) \\(.size[0])x\\(.size[1])\"')\" - | tee ~/Pictures/Screenshots/$(date +%Y%m%d_%H%M%S).png | wl-copy --type image/png"))

-- ── Floating window navigation ───────────────────────────────
-- Move focus between windows by direction
hl.bind(mainMod .. " + Left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + Right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + Up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + Down",  hl.dsp.focus({ direction = "down" }))

-- Move the active window by direction
hl.bind(mainMod .. " + SHIFT + Left",  hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + Right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + Up",    hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + Down",  hl.dsp.window.move({ direction = "down" }))

-- Swap the active window with a neighbor
hl.bind(mainMod .. " + CTRL + Left",  hl.dsp.window.swap({ direction = "left" }))
hl.bind(mainMod .. " + CTRL + Right", hl.dsp.window.swap({ direction = "right" }))
hl.bind(mainMod .. " + CTRL + Up",    hl.dsp.window.swap({ direction = "up" }))
hl.bind(mainMod .. " + CTRL + Down",  hl.dsp.window.swap({ direction = "down" }))

-- Resize the active floating window
hl.bind(mainMod .. " + R + Left",  hl.dsp.window.resize({ x = -20, y = 0,   relative = true }))
hl.bind(mainMod .. " + R + Right", hl.dsp.window.resize({ x = 20,  y = 0,   relative = true }))
hl.bind(mainMod .. " + R + Up",    hl.dsp.window.resize({ x = 0,   y = -20, relative = true }))
hl.bind(mainMod .. " + R + Down",  hl.dsp.window.resize({ x = 0,   y = 20,  relative = true }))

-- Floating window actions
hl.bind(mainMod .. " + P",         hl.dsp.window.center())
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ action = "toggle", mode = "fullscreen" }))
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.window.pin())
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.window.bring_to_top())

-- ── Mouse window drag/resize ─────────────────────────────────
hl.bind("ALT + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind("ALT + mouse:273", hl.dsp.window.resize(), { mouse = true })
