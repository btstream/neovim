-- File encoding and line-ending format (`UTF-8 ╱ `).
local blocks = require("plugins.heirline.lib.blocks")
local conditions = require("plugins.heirline.lib.conditions")

local format_icons = {
    dos = "",
    unix = "",
    mac = "",
}

local format_colors = {
    dos = "blue",
    unix = "yellow",
    mac = "LightGrey",
}

local M = {}

---@return table
function M.make()
    local encoding = {
        provider = function()
            return vim.bo.fenc:upper() .. " "
        end,
        hl = function()
            if conditions.show_separators() then
                return { fg = "LightGrey" }
            end
        end,
    }

    local format = {
        provider = function()
            local ff = vim.bo.fileformat
            return " " .. (format_icons[ff] or ff) .. " "
        end,
        hl = function()
            if conditions.show_separators() then
                return { fg = format_colors[vim.bo.fileformat] }
            end
        end,
    }

    return {
        encoding,
        blocks.separator({ dir = "left" }),
        format,
    }
end

return M
