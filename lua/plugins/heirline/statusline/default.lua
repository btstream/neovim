-- Statusline layout for normal editing buffers.
local blocks = require("plugins.heirline.lib.blocks")
local conditions = require("plugins.heirline.lib.conditions")
local events = require("plugins.heirline.lib.events")

local align = require("plugins.heirline.components.align")
local cwd = require("plugins.heirline.components.cwd")
local diagnostics = require("plugins.heirline.components.diagnostics")
local file_icon = require("plugins.heirline.components.file_icon")
local file_status = require("plugins.heirline.components.file_status")
local fileformat = require("plugins.heirline.components.fileformat")
local git = require("plugins.heirline.components.git")
local lazy_updates = require("plugins.heirline.components.lazy_updates")
local location = require("plugins.heirline.components.location")
local lsp = require("plugins.heirline.components.lsp")
local mode = require("plugins.heirline.components.mode")
local ssh = require("plugins.heirline.components.ssh")

local left_pill = blocks.pill({
    side = "right",
    update = events.path,
    cwd.make(),
    file_status.make(),
})

local git_diagnostics_sep = blocks.inline_separator({
    condition = function()
        return conditions.has_git() and conditions.has_diagnostics()
    end,
    update = events.git_diagnostics_sep,
})

local right_pill = blocks.pill({
    side = "left",
    {
        file_icon.make(),
        lsp.make(),
        update = events.lsp,
    },
    {
        blocks.separator({ dir = "left" }),
        lazy_updates.make(),
        condition = lazy_updates.has_updates,
        update = events.lazy,
    },
})

return {
    mode.make(),
    ssh.make(),
    left_pill,
    git.make(),
    git_diagnostics_sep,
    diagnostics.make(),
    align.make(),
    fileformat.make(),
    right_pill,
    location.make(),
}
