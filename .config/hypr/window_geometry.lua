-- Window geometry persistence for floating windows
-- Saves each app's floating size + position on close and restores it on open.
-- State is a simple tab-separated file: class <TAB> x <TAB> y <TAB> w <TAB> h

local STATE_DIR  = (os.getenv("XDG_STATE_HOME") or (os.getenv("HOME") .. "/.local/state")) .. "/hypr"
local STATE_FILE = STATE_DIR .. "/window-geometry.tsv"

local geo = {}

local function ensure_dir()
    os.execute("mkdir -p '" .. STATE_DIR .. "'")
end

local function load()
    geo = {}
    local f = io.open(STATE_FILE, "r")
    if not f then
        return
    end
    for line in f:lines() do
        local class, x, y, w, h = line:match("^(.-)\t(-?%d+)\t(-?%d+)\t(%d+)\t(%d+)$")
        if class and class ~= "" then
            geo[class] = {
                x = tonumber(x),
                y = tonumber(y),
                w = tonumber(w),
                h = tonumber(h),
            }
        end
    end
    f:close()
end

local function save()
    ensure_dir()
    local f = io.open(STATE_FILE, "w")
    if not f then
        return
    end
    for class, g in pairs(geo) do
        f:write(string.format("%s\t%d\t%d\t%d\t%d\n", class, g.x, g.y, g.w, g.h))
    end
    f:close()
end

local function vec2(v)
    if type(v) ~= "table" then
        return nil
    end
    return v[1] or v.x, v[2] or v.y
end

local function wh(v)
    if type(v) ~= "table" then
        return nil
    end
    -- Hyprland pushes size as { x = width, y = height }
    return v[1] or v.w or v.x, v[2] or v.h or v.y
end

-- Restore saved geometry when a window opens
hl.on("window.open", function(w)
    if w == nil then
        return
    end
    local class = w.class
    if type(class) ~= "string" or class == "" then
        return
    end
    local g = geo[class]
    if not g then
        return
    end
    -- Apply slightly after the window is mapped so apps don't override it
    hl.timer(function()
        hl.dispatch(hl.dsp.window.move({ x = g.x, y = g.y, relative = false, window = w }))
        hl.dispatch(hl.dsp.window.resize({ x = g.w, y = g.h, relative = false, window = w }))
    end, { timeout = 80, type = "oneshot" })
end)

-- Save geometry when a floating window closes
hl.on("window.close", function(w)
    if w == nil then
        return
    end
    local class = w.class
    if type(class) ~= "string" or class == "" then
        return
    end
    if not w.floating then
        return
    end
    local x, y = vec2(w.at)
    local width, height = wh(w.size)
    if not (x and y and width and height) then
        return
    end
    if width <= 0 or height <= 0 then
        return
    end
    geo[class] = { x = x, y = y, w = width, h = height }
    save()
end)

load()