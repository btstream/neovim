-- Flexible alignment spacer (`%=`) separating left and right statusline sides.
local M = {}

---@return table
function M.make()
    return {
        provider = "%=",
        hl = { bg = "gray" },
        update = "ColorScheme",
    }
end

return M
