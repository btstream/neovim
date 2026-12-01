-- Shared autocmd event lists used by heirline's `update` cache invalidation.

-- 'modified' option changes; OptionSet covers it cleanly since Neovim 0.13.
local modified_option_event = vim.fn.has("nvim-0.13") == 1 and "OptionSet" or "BufModifiedSet"

---@type table<string, string[]|table>
return {
    -- mode / ssh badges: refresh on every mode or window/buffer switch
    mode = { "ModeChanged", "WinEnter", "BufEnter", "BufWinLeave", "BufAdd", "WinClosed", "WinLeave" },
    -- cwd + file status pill: also follows directory changes and the 'modified' flag
    path = {
        "ModeChanged",
        "WinEnter",
        "BufEnter",
        "BufAdd",
        "BufWinLeave",
        "WinClosed",
        modified_option_event,
        "DirChanged",
    },
    -- special panel filetype labels
    panel = { "WinEnter", "BufEnter", "BufWinEnter", "BufWinLeave", "WinClosed" },
    -- git branch & diff: no `pattern`, because a pattern would also filter
    -- BufEnter/WinEnter by buffer name. "User" covers GitSignsUpdate and the
    -- async remote-icon probe.
    git = { "BufEnter", "WinEnter", "BufWinEnter", "User" },
    -- pure buffer diagnostics
    diagnostics = { "DiagnosticChanged", "BufEnter" },
    -- separator between git and diagnostics follows both sources
    git_diagnostics_sep = { "DiagnosticChanged", "BufEnter", "WinEnter", "User" },
    -- lsp server listing and file icon
    lsp = { "LspAttach", "LspDetach", "WinEnter", "BufEnter", "BufLeave", "WinLeave", "BufWinEnter", "BufWinLeave" },
    -- lazy.nvim plugin update checker
    lazy = { "User", pattern = "LazyCheck" },
    -- cursor position segment
    location = { "ModeChanged", "WinEnter", "BufEnter", "BufWinLeave", "CursorMoved", "CursorMovedI" },
}
