-- Vim mode badge (with optional special-filetype icon mode for panel/terminal layouts).
local mode_icons = require("themes.icons").mode_icons
local get_mode_color = require("themes.heirline").get_mode_color
local conditions = require("plugins.heirline.lib.conditions")
local events = require("plugins.heirline.lib.events")

-- stylua: ignore start
local mode_names = {
    ["n"]     = "NORMAL",
    ["no"]    = "O-PENDING",
    ["nov"]   = "O-PENDING",
    ["noV"]   = "O-PENDING",
    ["no\22"] = "O-PENDING",
    ["niI"]   = "NORMAL",
    ["niR"]   = "NORMAL",
    ["niV"]   = "NORMAL",
    ["nt"]    = "NORMAL",
    ["v"]     = "VISUAL",
    ["vs"]    = "VISUAL",
    ["V"]     = "V-LINE",
    ["Vs"]    = "V-LINE",
    ["\22"]   = "V-BLOCK",
    ["\22s"]  = "V-BLOCK",
    ["s"]     = "SELECT",
    ["S"]     = "S-LINE",
    ["\19"]   = "S-BLOCK",
    ["i"]     = "INSERT",
    ["ic"]    = "INSERT",
    ["ix"]    = "INSERT",
    ["R"]     = "REPLACE",
    ["Rc"]    = "REPLACE",
    ["Rx"]    = "REPLACE",
    ["Rv"]    = "V-REPLACE",
    ["Rvc"]   = "V-REPLACE",
    ["Rvx"]   = "V-REPLACE",
    ["c"]     = "COMMAND",
    ["cv"]    = "EX",
    ["ce"]    = "EX",
    ["r"]     = "REPLACE",
    ["rm"]    = "MORE",
    ["r?"]    = "CONFIRM",
    ["!"]     = "SHELL",
    ["t"]     = "TERMINAL",
}
-- stylua: ignore end

local M = {}

---@param opts? { prefer_ft_icon?: boolean }
---@return table
function M.make(opts)
    local prefer_ft_icon = opts and opts.prefer_ft_icon == true

    return {
        init = function(self)
            self.mode = vim.fn.mode(1) -- :h mode()
        end,
        provider = function(self)
            if prefer_ft_icon then
                local ft_icon = conditions.get_special_icon()
                if ft_icon ~= nil then
                    return " " .. ft_icon .. " "
                end
            end

            local short = self.mode:sub(1, 1)
            local icon = mode_icons[self.mode] or mode_icons[short] or mode_icons["n"]
            local name = mode_names[self.mode] or mode_names[short] or self.mode
            return " " .. icon .. " " .. name .. " "
        end,
        hl = get_mode_color,
        update = events.mode,
    }
end

return M
