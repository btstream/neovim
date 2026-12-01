-- Buffer diagnostics counts (Error / Warn / Info / Hint).
local signs = require("themes.icons").lsp_diagnostic_signs
local blocks = require("plugins.heirline.lib.blocks")
local events = require("plugins.heirline.lib.events")

local severity = vim.diagnostic.severity

local M = {}

---@return table
function M.make()
    return {
        condition = function(self)
            local counts = vim.diagnostic.count(0)
            self.counts = {
                error = counts[severity.ERROR] or 0,
                warn = counts[severity.WARN] or 0,
                info = counts[severity.INFO] or 0,
                hint = counts[severity.HINT] or 0,
            }
            return self.counts.error + self.counts.warn + self.counts.info + self.counts.hint > 0
        end,
        blocks.counter({
            icon = signs.Error,
            hl = { fg = "DarkRed" },
            get = function(self)
                return self.counts.error
            end,
        }),
        blocks.counter({
            icon = signs.Warn,
            hl = { fg = "purple" },
            get = function(self)
                return self.counts.warn
            end,
        }),
        blocks.counter({
            icon = signs.Info,
            hl = { fg = "blue" },
            get = function(self)
                return self.counts.info
            end,
        }),
        blocks.counter({
            icon = signs.Hint,
            hl = { fg = "cyan" },
            get = function(self)
                return self.counts.hint
            end,
        }),
        update = events.diagnostics,
    }
end

return M
