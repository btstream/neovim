local borders = require("themes.borders")

return {
    "folke/noice.nvim",
    event = "VeryLazy",
    -- enabled = false,
    dependencies = {
        -- if you lazy-load any plugin below, make sure to add proper `module="..."` entries
        "MunifTanjim/nui.nvim",
    },
    opts = {
        cmdline = {
            view = "cmdline_input",
            format = {
                cmdline = { pattern = "^:", icon = "  ", lang = "vim" },
                search_down = {
                    kind = "search",
                    pattern = "^/",
                    icon = require("themes.icons").common_ui_icons.search_result .. " ",
                    lang = "regex",
                },
                search_up = {
                    kind = "search",
                    pattern = "^%?",
                    icon = require("themes.icons").common_ui_icons.search_result .. " ",
                    lang = "regex",
                },
                filter = { pattern = "^:%s*!", icon = "$", lang = "bash" },
                lua = { pattern = { "^:%s*lua%s+", "^:%s*lua%s*=%s*", "^:%s*=%s*" }, icon = "  ", lang = "lua" },
                help = {
                    pattern = "^:%s*he?l?p?%s+",
                    icon = " " .. require("themes.icons").filetype_icons.help .. " ",
                },
                input = { view = "cmdline_input" }
            },
        },
        views = {
            notify = {
                replace = true
            },
            cmdline_popup = {
                border = {
                    style = borders.left_bar,
                },
            },
            cmdline_input = {
                border = {
                    style = borders.left_bar,
                    padding = { 0, 1 },
                },
            },
            cmdline_popupmenu = {
                border = {
                    style = borders.solid,
                    padding = { 0, 1 },
                },
                win_options = {
                    winhighlight = {
                        Normal = "NoicePopupmenu",
                        NormalFloat = "NoicePopupmenu",
                        FloatBorder = "NoicePopupmenuBorder",
                        CursorLine = "NoicePopupmenuSelected",
                    },
                },
            },
            popupmenu = {
                border = {
                    style = borders.solid,
                },
                win_options = {
                    winhighlight = {
                        Normal = "NoicePopupmenu",
                        NormalFloat = "NoicePopupmenu",
                        FloatBorder = "NoicePopupmenuBorder",
                        CursorLine = "NoicePopupmenuSelected",
                    },
                },
            },
            confirm = {
                border = {
                    style = borders.left_bar,
                    text = { top = " 󰬚 Confirm ", top_align = "center" },
                },
                win_options = {
                    winhighlight = {
                        Normal = "NoiceConfirm",
                        NormalFloat = "NoiceConfirm",
                        FloatBorder = "NoiceConfirmBorder",
                        FloatTitle = "NoiceConfirmTitle",
                    },
                },
            },
        },
        lsp = {
            progress = {
                enabled = false,
                format_done = {
                    { "󰄬 ", hl_group = "NoiceLspProgressSpinner" },
                    { "{data.progress.title} ", hl_group = "NoiceLspProgressTitle" },
                    { "{data.progress.client} ", hl_group = "NoiceLspProgressClient" },
                },
            },
            -- override markdown rendering so that **cmp** and other plugins use **Treesitter**
            override = {
                ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
                ["vim.lsp.util.stylize_markdown"] = true,
                ["cmp.entry.get_documentation"] = true,
            },
            hover = {
                opts = {
                    border = {
                        text = { top = " 󰬋 Documentation ", top_align = "center" },
                    },
                    win_options = {
                        winhighlight = {
                            Normal = "LspWinHoverNormal",
                            NormalFloat = "LspWinHoverNormal",
                            FloatBorder = "LspWinHoverBorder",
                            FloatTitle = "LspWinHoverTitle",
                        },
                    },
                },
            },
            signature = {
                enabled = false,
                opts = {
                    border = {
                        text = { top = " 󰊕 Signature ", top_align = "center" },
                    },
                    win_options = {
                        winhighlight = {
                            Normal = "LspWinHoverNormal",
                            NormalFloat = "LspWinHoverNormal",
                            FloatBorder = "LspWinHoverBorder",
                            FloatTitle = "LspWinSignatureTitle",
                        },
                    },
                },
            },
            documentation = {
                opts = {
                    border = {
                        style = borders.solid,
                    },
                    size = {
                        max_width = "80",
                    },
                    buf_options = {
                        filetype = "documentation",
                    },
                    win_options = {
                        winhighlight = {
                            Normal = "LspWinHoverNormal",
                            NormalFloat = "LspWinHoverNormal",
                            FloatBorder = "LspWinHoverBorder",
                            FloatTitle = "LspWinHoverTitle",
                        },
                    },
                },
            },
        },
        -- you can enable a preset for easier configuration
        presets = {
            bottom_search = true,         -- use a classic bottom cmdline for search
            command_palette = true,       -- position the cmdline and popupmenu together
            long_message_to_split = true, -- long messages will be sent to a split
            inc_rename = false,           -- enables an input dialog for inc-rename.nvim
            lsp_doc_border = true,        -- add a border to hover docs and signature help
        },
    },
    config = function(_, opts)
        require("noice").setup(opts)
    end,
}
