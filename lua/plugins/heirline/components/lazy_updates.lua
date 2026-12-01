-- Clickable lazy.nvim pending plugin updates badge.
local checker = require("lazy.manage.checker")
local lazy_status = require("lazy.status")
local utils_lazy = require("utils.lazy")
local conditions = require("plugins.heirline.lib.conditions")

local M = {}

M.has_updates = lazy_status.has_updates

---@return table
function M.make()
    return {
        provider = function()
            return "  " .. #checker.updated .. " "
        end,
        hl = function()
            if conditions.show_separators() then
                return { fg = "blue" }
            end
        end,
        on_click = {
            callback = utils_lazy.update_outdated,
            name = "statusline_update_plugins",
        },
    }
end

return M
