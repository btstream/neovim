-- SSH session indicator (full hostname in normal buffers, icon-only in panels).
local uv = vim.uv or vim.loop
local is_ssh_session = require("utils.os.terminal").is_ssh_session
local events = require("plugins.heirline.lib.events")

local M = {}

---@param opts? { compact?: boolean }
---@return table
function M.make(opts)
    local compact = opts and opts.compact == true

    return {
        init = function(self)
            self.host = uv.os_gethostname()
        end,
        provider = function(self)
            if compact then
                return " 󰢹 "
            end
            return " 󰢹 " .. self.host .. " "
        end,
        condition = is_ssh_session,
        hl = { fg = "black", bg = "orange" },
        update = events.mode,
    }
end

return M
