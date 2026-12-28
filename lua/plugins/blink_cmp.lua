return {
    'saghen/blink.cmp',
    -- optional: provides snippets for the snippet source
    dependencies = {
        'saghen/blink.lib',
        'rafamadriz/friendly-snippets',
        "xzbdmw/colorful-menu.nvim",
        'ribru17/blink-cmp-spell',
    },

    event = { "InsertEnter", "CmdlineEnter" },

    -- use a release tag to download pre-built binaries
    -- version = '2.*',
    -- AND/OR build from source, requires nightly: https://rust-lang.github.io/rustup/concepts/channels.html#working-with-nightly-rust
    -- build = 'cargo build --release',
    -- If you use nix, you can build from source using latest nightly rust with:
    -- build = 'nix run .#build-plugin',
    build = function()
        -- build the fuzzy matcher, optionally add a timeout to `pwait(timeout_ms)`
        -- you can use `gb` in `:Lazy` to rebuild the plugin as needed
        require('blink.cmp').build():pwait()
    end,

    config = function()
        local symbol_maps = require("themes.icons").lsp_symbols

        local source_priority = {
            ["spell"] = 256,
            ['path'] = 255,
            ['snippets'] = 254,
            ['lsp'] = 252,
            ['lazydev'] = 251,
            ['buffer'] = 249,
        }

        require("colorful-menu").setup({})
        require("blink.cmp").setup({
            keymap = { preset = 'enter' },

            appearance = {
                nerd_font_variant = 'mono',
            },

            completion = {
                documentation = {
                    auto_show = true,
                    window = {
                        border = require("themes.borders").solid,
                        winhighlight =
                        "Normal:BlinkCmpDoc,FloatBorder:BlinkCmpDocBorder,CursorLine:BlinkCmpDocCursorLine,Search:None",
                    },
                },
                menu = {
                    border = require("themes.borders").solid,
                    winhighlight =
                    "Normal:BlinkCmpMenu,FloatBorder:BlinkCmpMenuBorder,CursorLine:BlinkCmpMenuSelection,Search:None",
                    draw = {
                        padding = 0,
                        columns = { { "kind_icon" }, { "label", gap = 1 } },
                        components = {
                            kind_icon = {
                                ellipsis = false,
                                text = function(ctx)
                                    if ctx.source_id == "spell" then
                                        return "  "
                                    end
                                    return " " .. symbol_maps[ctx.kind] .. " "
                                end,
                                highlight = function(ctx)
                                    local group = ctx.kind_hl
                                    if ctx.source_id == "spell" then
                                        group = "BlinkCmpKind"
                                    end
                                    return { { group = group, priority = 20000 } }
                                end,
                            },
                            label = {
                                width = { min = 30, max = 60 },
                                text = function(ctx)
                                    return require("colorful-menu").blink_components_text(ctx)
                                end,
                                highlight = function(ctx)
                                    return require("colorful-menu").blink_components_highlight(ctx)
                                end,
                            },
                        },
                    },
                },
            },

            cmdline = {
                enabled = false,
                keymap = { preset = 'inherit' },
                completion = { menu = { auto_show = true } },
            },

            sources = {
                default = { 'lazydev', 'lsp', 'path', 'snippets', 'buffer', "spell" },

                per_filetype = {
                    ade_input = { "ade" }
                },

                providers = {
                    -- spell source
                    spell = {
                        name = 'Spell',
                        module = 'blink-cmp-spell',
                        opts = {
                            -- EXAMPLE: Only enable source in `@spell` captures, and disable it
                            -- in `@nospell` captures.
                            enable_in_context = function()
                                local curpos = vim.api.nvim_win_get_cursor(0)
                                local captures = vim.treesitter.get_captures(
                                    0,
                                    { curpos[1] - 1, curpos[2] - 1 }
                                )
                                local in_spell_capture = false
                                for _, cap in ipairs(captures) do
                                    if cap.capture == 'spell' then
                                        in_spell_capture = true
                                    elseif cap.capture == 'nospell' then
                                        return false
                                    end
                                end
                                return in_spell_capture
                            end,
                        },
                    },

                    lazydev = {
                        name = "LazyDev",
                        module = "lazydev.integrations.blink",
                        -- make lazydev completions top priority (see `:h blink.cmp`)
                        score_offset = 100,
                    },

                    ade = { name = "ADE", module = "ade.completion.blink" },

                    -- codeium = { name = 'Codeium', module = 'codeium.blink', async = true },
                },
            },

            -- signature = { enabled = true },

            fuzzy = {
                implementation = "prefer_rust_with_warning",
                sorts = {
                    'exact',
                    'score',
                    function(a, b)
                        local a_priority = source_priority[a.source_id]
                        local b_priority = source_priority[b.source_id]
                        if a_priority ~= b_priority then return a_priority > b_priority end
                    end,
                    function(a, b)
                        local sort = require('blink.cmp.fuzzy.sort')
                        if a.source_id == 'spell' and b.source_id == 'spell' then
                            return sort.label(a, b)
                        end
                    end,
                    -- This is the normal default order, which we fall back to
                    'kind',
                    'label',
                },
            }
        })
        -- ensure cmp window is closed
        vim.api.nvim_create_autocmd("ModeChanged", {
            callback = vim.schedule_wrap(function(ev)
                local cmp = require("blink.cmp")
                if ev.match == "i:n" then
                    if cmp.is_menu_visible() then
                        cmp.cancel()
                    end
                end
            end)
        })
    end,
    opts_extend = { "sources.default" }
}
