-- Raise-on-focus: switching to a window (keybind, workspace switch, Alt+Tab,
-- click) brings it to the top of the stacking order, like a traditional DE.
-- Hover focus (focus follows mouse) is the one exception: moving the pointer
-- over a window must not reshuffle the stack.

local FOCUS_REASON_FFM = 1 -- FOCUS_REASON_FFM: set by focus-follows-mouse

hl.on("window.active", function(w, reason)
    if w == nil then
        return
    end
    if reason == FOCUS_REASON_FFM then
        return
    end
    hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top", window = w }))
end)
