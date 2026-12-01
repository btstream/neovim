-- Current buffer filetype and attached LSP server names.
local M = {}

---@return table
function M.make()
    return {
        init = function(self)
            self.clients = {}
            for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
                if client.name ~= "null-ls" then
                    table.insert(self.clients, client.name)
                end
            end
        end,
        provider = function(self)
            if #self.clients == 0 then
                return " " .. vim.bo.filetype .. " "
            end
            return " " .. vim.bo.filetype .. " [" .. table.concat(self.clients, ",") .. "] "
        end,
    }
end

return M
