-- Human-readable filetype label for special/panel buffers.
local conditions = require("plugins.heirline.lib.conditions")
local ft_namemapper = require("plugins.heirline.lib.ft_namemapper")

local M = {}

---@param opts? { update?: any }
---@return table
function M.make(opts)
    local component = {
        provider = function()
            return " " .. ft_namemapper[conditions.current_ft()] .. " "
        end,
    }

    if opts and opts.update then
        component.update = opts.update
    end

    return component
end

return M
