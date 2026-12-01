-- Git branch (with async hosting-platform icon) and gitsigns diff counters.
local icons = require("themes.icons").gitstatus_icons
local blocks = require("plugins.heirline.lib.blocks")
local events = require("plugins.heirline.lib.events")
local git_remote = require("plugins.heirline.lib.git_remote")

local function open_git_branches()
    if Snacks and Snacks.picker and Snacks.picker.git_branches then
        Snacks.picker.git_branches()
    elseif vim.fn.exists(":Telescope") == 2 then
        vim.cmd("Telescope git_branches")
    end
end

local M = {}

---@return table
function M.make()
    local branch = {
        provider = function(self)
            return " " .. git_remote.get_icon(self.git_root_dir) .. " " .. vim.b[0].gitsigns_head
        end,
        hl = { fg = "LightGrey" },
        condition = function()
            return vim.b[0].gitsigns_head ~= nil
        end,
        on_click = {
            callback = open_git_branches,
            name = "statusline_git_branches",
        },
    }

    local diff = {
        init = function(self)
            self.git_status = vim.b[0].gitsigns_status_dict or {}
        end,
        condition = function()
            local status = vim.b[0].gitsigns_status_dict
            return status ~= nil and ((status.added or 0) + (status.removed or 0) + (status.changed or 0)) > 0
        end,
        blocks.inline_separator(),
        blocks.counter({
            icon = icons.modified,
            hl = { fg = "cyan" },
            get = function(self)
                return self.git_status.changed
            end,
        }),
        blocks.counter({
            icon = icons.added,
            hl = { fg = "green" },
            get = function(self)
                return self.git_status.added
            end,
        }),
        blocks.counter({
            icon = icons.deleted,
            hl = { fg = "DarkRed" },
            get = function(self)
                return self.git_status.removed
            end,
        }),
    }

    return {
        init = function(self)
            self.git_root_dir = git_remote.find_root(0)
        end,
        branch,
        diff,
        update = events.git,
    }
end

return M
