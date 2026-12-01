-- Buffer filetype icon from nvim-web-devicons (with fallbacks for unnamed/unknown files).
local devicons = require("nvim-web-devicons")
local icons = require("themes.icons").common_ui_icons

local M = {}

---@return table
function M.make()
    return {
        init = function(self)
            local filename = vim.api.nvim_buf_get_name(0)
            local ext = vim.fn.fnamemodify(filename, ":e")
            self.icon, self.icon_color = devicons.get_icon_color(filename, ext)
            if filename == "" then
                self.icon = icons.file_new
            else
                self.icon = self.icon or icons.file_common
            end
        end,
        provider = function(self)
            return " " .. self.icon
        end,
        hl = function(self)
            return { fg = self.icon_color }
        end,
    }
end

return M
