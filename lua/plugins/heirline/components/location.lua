-- Cursor line:column indicator (with optional special-filetype icon mode).
local icons = require("themes.icons").common_ui_icons
local get_mode_color = require("themes.heirline").get_mode_color
local conditions = require("plugins.heirline.lib.conditions")
local events = require("plugins.heirline.lib.events")

local M = {}

---@param opts? { prefer_ft_icon?: boolean, always_colored?: boolean }
---@return table
function M.make(opts)
    local prefer_ft_icon = opts and opts.prefer_ft_icon == true
    local always_colored = opts and opts.always_colored == true

    return {
        provider = function()
            if prefer_ft_icon then
                local ft_icon = conditions.get_special_icon()
                if ft_icon ~= nil then
                    return " " .. ft_icon .. " "
                end
            end
            return " " .. icons.line_number .. " %2l:%2c "
        end,
        hl = function()
            if always_colored or conditions.show_separators() == true then
                return get_mode_color()
            end
        end,
        update = events.location,
    }
end

return M
