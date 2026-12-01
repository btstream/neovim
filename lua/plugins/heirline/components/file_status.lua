-- Self-contained buffer status badge (modified / readonly / suda://).
local icons = require("themes.icons").common_ui_icons

local function is_readonly()
    return vim.bo.modifiable == false or vim.bo.readonly == true
end

local M = {}

---@return table
function M.make()
    return {
        init = function(self)
            self.is_suda = vim.api.nvim_buf_get_name(0):match("^suda://") ~= nil
        end,
        provider = function(self)
            if vim.bo.modified then
                return " " .. icons.file_modified .. " "
            end
            if is_readonly() or self.is_suda then
                return " " .. icons.file_readonly .. " "
            end
            return " "
        end,
        hl = function(self)
            if vim.bo.modified then
                return { fg = "green" }
            end
            if is_readonly() then
                return { fg = "orange" }
            end
            if self.is_suda then
                return { fg = "red" }
            end
        end,
    }
end

return M
