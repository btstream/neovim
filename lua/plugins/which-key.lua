local theme_icons = require("themes.icons")
local icons = theme_icons.common_ui_icons
local lsp_icons = theme_icons.lsp_diagnostic_signs
local dap_icons = theme_icons.dap_icons
local ft_icons = theme_icons.filetype_icons

return {
    "folke/which-key.nvim",
    event = { "User BufReadRealFilePost" },
    opts = {
        win = {
            border = require("themes.borders").solid,
            wo = {
                winblend = 0,
            },
        },
        spec = {
            -- <C-k> tool prefix
            { "<C-k>b", desc = "Sidebar (Neo-tree)", icon = { icon = icons.file_explorer, color = "cyan" } },
            { "<C-k>o", desc = "Outline", icon = { icon = icons.symbols_outlne, color = "blue" } },
            { "<C-k>z", desc = "Zen mode", icon = { icon = "󰒲 ", color = "azure" } },
            { "<C-k>p", desc = "Find files", icon = { icon = "󰈞 ", color = "green" } },
            { "<C-k><C-p>", desc = "All pickers", icon = { icon = "󰀶 ", color = "green" } },
            { "<C-k>s", desc = "Document symbols", icon = { icon = theme_icons.lsp_symbols.Class, color = "purple" } },
            { "<C-k>S", desc = "Workspace symbols", icon = { icon = theme_icons.lsp_symbols.Namespace, color = "purple" } },
            { "<C-k>r", desc = "Resume last picker", icon = { icon = icons.history, color = "yellow" } },
            { "<C-k>f", desc = "Search workspace", icon = { icon = icons.search_result, color = "green" } },
            { "<C-k>w", desc = "Search current word", icon = { icon = "󰊄 ", color = "green" } },
            { "<C-k>t", desc = "Terminal", icon = { icon = "󰆍 ", color = "red" } },
            { "<C-k>g", desc = "Lazygit", icon = { icon = icons.git, color = "orange" } },
            { "<C-k>h", desc = "Find and replace", icon = { icon = "󰛔 ", color = "orange" } },
            { "<C-k>H", desc = "Find and replace (prefill word)", icon = { icon = "󰛔 ", color = "orange" } },
            { "<C-k>c", mode = "i", desc = "Single-line comment frame", icon = { icon = "󰆉 ", color = "grey" } },
            { "<C-k>C", mode = "i", desc = "Multi-line comment frame", icon = { icon = "󰆉 ", color = "grey" } },
            { "<C-k>d", desc = "TODO list", icon = { icon = "󰄬 ", color = "yellow" } },
            { "<C-k>U", desc = "Update outdated plugins", icon = { icon = icons.update, color = "blue" } },
            { "<C-k><C-a>", mode = { "n", "i" }, icon = { icon = ft_icons.ade_chat, color = "purple" } },
            { "<C-k>.", mode = { "n", "v" }, icon = { icon = "󰌵 ", color = "yellow" } },

            -- <leader> groups & mappings
            { "<leader>a", group = "AI (ade)", icon = { icon = "󰚩 ", color = "purple" } },
            { "<leader>ac", icon = { icon = ft_icons.ade_chat, color = "purple" } },

            { "<leader>b", group = "Buffer", icon = { icon = icons.buffers, color = "cyan" } },
            { "<leader>bb", desc = "List open buffers", icon = { icon = icons.buffers, color = "cyan" } },
            { "<leader>bd", desc = "Close current buffer", icon = { icon = "󰅖 ", color = "red" } },

            { "<leader>c", group = "Comment frame", icon = { icon = "󰆉 ", color = "grey" } },
            { "<leader>cc", desc = "Single-line comment frame", icon = { icon = "󰆉 ", color = "grey" } },
            { "<leader>cC", desc = "Multi-line comment frame", icon = { icon = "󰆉 ", color = "grey" } },

            { "<leader>d", group = "Debug (DAP)", icon = { icon = "󰃤 ", color = "red" } },
            { "<leader>db", desc = "Toggle breakpoint", icon = { icon = dap_icons.BreakPoint, color = "red" } },
            { "<leader>dB", desc = "Conditional breakpoint", icon = { icon = dap_icons.BreakPointCondition, color = "orange" } },
            { "<leader>dp", desc = "Log point", icon = { icon = dap_icons.BreakLogPoint, color = "yellow" } },
            { "<leader>dr", desc = "Open REPL", icon = { icon = "󰆍 ", color = "green" } },
            { "<leader>dl", desc = "Run last", icon = { icon = "󰑙 ", color = "blue" } },

            { "<leader>f", group = "Find / File", icon = { icon = "󰈞 ", color = "green" } },
            { "<leader>fh", desc = "Open file history", icon = { icon = icons.history, color = "yellow" } },

            { "<leader>n", group = "Doc comments (Neogen)", icon = { icon = "󰆏 ", color = "blue" } },
            { "<leader>nf", desc = "Generate function docstring", icon = { icon = "󰊕 ", color = "blue" } },
            { "<leader>nc", desc = "Generate class docstring", icon = { icon = theme_icons.lsp_symbols.Class, color = "cyan" } },

            { "<leader>p", group = "Pick", icon = { icon = "󰍉 ", color = "cyan" } },
            { "<leader>pp", desc = "Pick buffer", icon = { icon = icons.buffers, color = "cyan" } },

            { "<leader>r", group = "Rename / Refactor", icon = { icon = "󰑕 ", color = "orange" } },
            { "<leader>rn", icon = { icon = "󰑕 ", color = "orange" } },

            { "<leader>s", group = "Search", icon = { icon = icons.search_result, color = "green" } },
            { "<leader>ss", desc = "Search config files", icon = { icon = icons.settings, color = "azure" } },

            { "<leader>x", group = "Diagnostics", icon = { icon = "󱖫 ", color = "green" } },
            { "<leader>xx", desc = "Buffer diagnostics", icon = { icon = lsp_icons.Warn, color = "yellow" } },
            { "<leader>xX", desc = "Workspace diagnostics", icon = { icon = lsp_icons.Error, color = "red" } },

            { "<leader>M", group = "SSH mounts", icon = { icon = "󰌘 ", color = "yellow" } },

            { "<leader>q", desc = "Close current buffer", icon = { icon = "󰅖 ", color = "red" } },
            { "<leader>Q", desc = "Close all other windows", icon = { icon = "󰖭 ", color = "red" } },

            -- standalone mappings: icon only, desc comes from the mapping itself
            { "gd", icon = { icon = "󰈞 ", color = "cyan" } },
            { "gD", icon = { icon = "󰳽 ", color = "cyan" } },
            { "gr", icon = { icon = "󰁦 ", color = "blue" } },
            { "gI", icon = { icon = "󰡱 ", color = "blue" } },
            { "gy", icon = { icon = "󰈞 ", color = "purple" } },
            { "K", icon = { icon = "󰋖 ", color = "azure" } },
            { "[d", icon = { icon = "󰒮 ", color = "yellow" } },
            { "]d", icon = { icon = "󰒭 ", color = "yellow" } },
            { "[c", icon = { icon = "󰒮 ", color = "orange" } },
            { "]c", icon = { icon = "󰒭 ", color = "orange" } },
            { "<C-b>", mode = { "n", "i", "v" }, icon = { icon = icons.buffers, color = "cyan" } },
            { "<F5>", mode = { "n", "i" }, icon = { icon = "󰐊 ", color = "green" } },
            { "<F6>", icon = { icon = "󰐊 ", color = "green" } },
            { "<F10>", icon = { icon = "󰆷 ", color = "blue" } },
            { "<F11>", icon = { icon = "󰆹 ", color = "blue" } },
            { "<F12>", icon = { icon = "󰆸 ", color = "blue" } },
        },
    },
}
