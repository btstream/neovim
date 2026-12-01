-- Minimal statusline layout for embedded terminal buffers.
local blocks = require("plugins.heirline.lib.blocks")
local conditions = require("plugins.heirline.lib.conditions")
local events = require("plugins.heirline.lib.events")

local align = require("plugins.heirline.components.align")
local lazy_updates = require("plugins.heirline.components.lazy_updates")
local location = require("plugins.heirline.components.location")
local mode = require("plugins.heirline.components.mode")
local ssh = require("plugins.heirline.components.ssh")

local updates_pill = blocks.pill({
    side = "left",
    condition = lazy_updates.has_updates,
    update = events.lazy,
    lazy_updates.make(),
})

return {
    condition = conditions.is_terminal,
    mode.make({ prefer_ft_icon = true }),
    ssh.make({ compact = true }),
    align.make(),
    updates_pill,
    location.make({ prefer_ft_icon = true, always_colored = true }),
}
