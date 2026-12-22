-- "external", "extend" or "mirror"
local screen_mode = "external"

local function sync_laptop_screen()
    local p = io.popen("grep -l '^connected' /sys/class/drm/card*-*/status | grep -v eDP")
    local external = p:read("a") ~= ""
    p:close()
    hl.monitor({
        output   = "eDP-1",
        mode     = "preferred",
        position = "auto",
        scale    = 1,
        disabled = external and screen_mode == "external",
    })
end

sync_laptop_screen()
hl.on("monitor.added", sync_laptop_screen)
hl.on("monitor.removed", sync_laptop_screen)

-- For normal uses:
-- hl.monitor({
--     output   = "",
--     mode     = "1920x1080",
--     position = "auto",
--     scale    = 1,
--     mirror   = "eDP-1",
-- })
--

-- Second monitor RULES
hl.monitor({
    output   = "HDMI-A-1",
    mode     = "1920x1080@100",
    position = "auto",
    scale    = 1,
    mirror   = screen_mode == "mirror" and "eDP-1" or nil,
})

hl.workspace_rule({ workspace = "1", monitor = "HDMI-A-1", default = true, persistent = true })
hl.workspace_rule({ workspace = "2", monitor = "HDMI-A-1", default = true, persistent = true })
hl.workspace_rule({ workspace = "3", monitor = "HDMI-A-1", default = true, persistent = true })
hl.workspace_rule({ workspace = "4", monitor = "HDMI-A-1", default = true, persistent = true })
hl.workspace_rule({ workspace = "5", monitor = "HDMI-A-1", default = true, persistent = true })
hl.workspace_rule({ workspace = "6", monitor = "HDMI-A-1", default = true, persistent = true })
hl.workspace_rule({ workspace = "7", monitor = "HDMI-A-1", default = true, persistent = true })
hl.workspace_rule({ workspace = "8", monitor = "HDMI-A-1", default = true, persistent = true })
hl.workspace_rule({ workspace = "9", monitor = "HDMI-A-1", default = true, persistent = true })
hl.workspace_rule({ workspace = "10", monitor = "HDMI-A-1", default = true, persistent = true })



require("source/environment")
require("source/binds")
require("source/autostart")
require("source/windowrules")
require("source/input")
require("source/appearance")
require("source/misc")

-- Shell bits that used to come from ambxst
require("source/shell")

-- Overrides
require("source/myown")
