-- Statusline layout for non-file panels, sidebars, dashboards, and tool windows.
local blocks = require("plugins.heirline.lib.blocks")
local conditions = require("plugins.heirline.lib.conditions")
local events = require("plugins.heirline.lib.events")

local align = require("plugins.heirline.components.align")
local filetype = require("plugins.heirline.components.filetype")
local lazy_updates = require("plugins.heirline.components.lazy_updates")
local location = require("plugins.heirline.components.location")
local mode = require("plugins.heirline.components.mode")
local ssh = require("plugins.heirline.components.ssh")

local left_pill = blocks.pill({
    side = "right",
    update = events.panel,
    filetype.make(),
})

local right_pill = blocks.pill({
    side = "left",
    filetype.make({ update = events.panel }),
    {
        blocks.separator({ dir = "left" }),
        lazy_updates.make(),
        condition = lazy_updates.has_updates,
        update = events.lazy,
    },
})

return {
    condition = conditions.is_special,
    mode.make({ prefer_ft_icon = true }),
    ssh.make({ compact = true }),
    left_pill,
    align.make(),
    right_pill,
    location.make({ prefer_ft_icon = true, always_colored = true }),
}
