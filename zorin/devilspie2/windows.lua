-- Screen 1920x1080 -> 80% = 1536x864, centered (192px / 108px margins)
local managed = {
    ["com.mitchellh.ghostty"] = true,
    ["dev.zed.Zed"] = true,
}

-- GNOME (Mutter) is already the compositor, so picom can't run here;
-- devilspie2 sets _NET_WM_WINDOW_OPACITY and Mutter honors it
local translucent = {
    ["com.mitchellh.ghostty"] = 0.9,
    ["dev.zed.Zed"] = 0.9,
    ["com.microsoft.VSCode"] = 0.9,
}

local class = get_window_class()

if managed[class] then
    unmaximize()
    set_window_geometry(192, 108, 1536, 864)
end

if translucent[class] then
    set_window_opacity(translucent[class])
end
