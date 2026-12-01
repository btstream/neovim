-- Buffer classification and statusline visibility predicates.
local filetype = require("utils.filetype")
local settings = require("settings")

local M = {}

local TERMINAL_FILETYPES = {
    snacks_terminal = true,
    terminal = true,
}

--- Filetype of the current (or specified) buffer.
--- Safe to pass directly as an heirline `condition` (ignores `self` table arg).
---@param buf? integer|table
---@return string
function M.current_ft(buf)
    if type(buf) == "number" then
        return vim.bo[buf].filetype
    end
    return filetype.current_buf_type()
end

--- Whether the buffer is a minimal terminal window (no path/filetype pills).
---@param buf? integer|table
---@return boolean
function M.is_terminal(buf)
    return TERMINAL_FILETYPES[M.current_ft(buf)] == true
end

--- Whether the buffer is a non-file panel/sidebar/dashboard buffer.
---@param buf? integer|table
---@return boolean, string
function M.is_special(buf)
    return filetype.is_nonefiletype(type(buf) == "number" and buf or nil)
end

--- Configured icon for a special buffer's filetype, if any.
---@return string?
M.get_special_icon = filetype.get_icon

--- Whether statusline separator glyphs and pill highlights should be drawn.
---@return boolean
function M.show_separators()
    return settings.theme.statusline.show_separators
end

--- Whether gitsigns has attached a branch head to the current buffer.
---@return boolean
function M.has_git()
    return vim.b[0].gitsigns_head ~= nil
end

--- Whether the current buffer has any diagnostics.
---@return boolean
function M.has_diagnostics()
    for _, count in pairs(vim.diagnostic.count(0)) do
        if count > 0 then
            return true
        end
    end
    return false
end

return M
