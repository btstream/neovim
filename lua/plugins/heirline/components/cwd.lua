-- Working directory segment (mode-tinted folder icon + fish-shortened cwd or [No Name]).
local get_mode_bg = require("themes.heirline").get_mode_bg
local path_utils = require("utils.os.path")

local unpack = table.unpack or unpack

---@return string
local function shorten_cwd()
    local raw = vim.fn.fnamemodify(vim.fn.getcwd(), ":p:~:h")
    local parts = vim.split(raw, "/")
    local shortened = {}

    for i = 1, #parts do
        if (i == 1 and parts[i] ~= "") or parts[i] == "" or i == #parts then
            shortened[i] = parts[i]:gsub("suda:", "")
        else
            shortened[i] = parts[i]:match("[^%u%l%d]?[%u%l%d]")
        end
    end

    return path_utils.join(unpack(shortened))
end

local M = {}

---@return table
function M.make()
    local icon = {
        provider = " ",
        hl = function(self)
            return { fg = get_mode_bg(self) }
        end,
    }

    local label = {
        provider = function()
            if #vim.api.nvim_buf_get_name(0) == 0 then
                return " [No Name]"
            end
            return " " .. shorten_cwd()
        end,
    }

    return { icon, label }
end

return M
