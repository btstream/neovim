local color_manager = require("themes.colors.manager")
local darken = color_manager.darken
local blend = color_manager.blend
local is_dark = color_manager.is_dark
local get_colors = color_manager.colors

local M = {}

-- color reference
-- {
--   "base0F": "#be5046",
--   "base0D": "#61afef",
--   "base07": "#c8ccd4",
--   "base05": "#abb2bf",
--   "base0E": "#c678dd",
--   "base02": "#3e4451",
--   "base0C": "#56b6c2",
--   "base01": "#353b45",
--   "base0B": "#98c379",
--   "base0A": "#e5c07b",
--   "base09": "#d19a66",
--   "base00": "#282c34",
--   "base08": "#e06c75",
--   "base03": "#545862",
--   "base06": "#b6bdca",
--   "base04": "#565c64"
-- }
function M.define()
    local colors = get_colors()
    -- print(vim.json.encode(colors))
    local dbg010 = darken(colors.base00, 0.10)
    local dbg015 = darken(colors.base00, 0.15)
    local dbg020 = darken(colors.base00, 0.20)

    -- Unified borderless 3-surface palette (recessed obsidian on dark themes)
    -- Surface 1 (float_bg): primary float (menu, list, hover, diagnostics, toast)
    -- Surface 2 (float_input_bg): active input & companion doc pane
    -- Surface 3 (float_preview_bg): code preview panes
    local dark = is_dark(colors.base00)
    local float_bg = dark and darken(colors.base00, 0.24) or darken(colors.base00, 0.05)
    local float_input_bg = dark and blend(colors.base00, colors.base01, 0.35) or colors.base00
    local float_preview_bg = dark and darken(colors.base00, 0.12) or darken(colors.base00, 0.03)
    local float_sel = blend(float_bg, colors.base0D, 0.14)
    local float_sep = blend(float_input_bg, colors.base03, 0.45)

    local function title(accent, bg)
        return {
            fg = accent,
            bg = bg or float_bg,
            bold = true,
        }
    end

    local float_title_muted = {
        fg = colors.base04,
        bg = float_preview_bg,
        bold = true,
    }

    --stylua: ignore
    return {

        ----------------------------------------------------------------------
        --                           Vim Commons                            --
        ----------------------------------------------------------------------
        -- EndOfBuffer = { fg = colors.base00, bg              = colors.base00 },
        VertSplit                   = { fg = dbg020 },
        WinSeparator                = "VertSplit",
        CursorLineNr                = { fg = darken(colors.base0D, 0.1), bg = "None" },
        LineNr                      = { fg = colors.base03, bg = "None" },
        SignColumn                  = { bg = "None" },
        ColorColumn                 = { bg = "None" },
        CursorColumn                = { bg = "None" },
        -- Folded      = { fg = darken(colors.base0A, 0.20) },
        FoldColumn                  = { fg = colors.base03, bg = "None" },
        TabLineSel                  = { bg = colors.base0D },

        ----------------------------------------------------------------------
        --                           NormalFloat                            --
        ----------------------------------------------------------------------
        NormalFloat                 = { fg = colors.base05, bg = float_bg },
        FloatSurfaceInput           = { fg = colors.base05, bg = float_input_bg },
        FloatSurfacePreview         = { fg = colors.base05, bg = float_preview_bg },
        FloatBorder                 = { fg = float_bg, bg = float_bg },
        FloatBorderFocus            = { fg = colors.base0D, bg = float_input_bg },
        FloatBorderPreview          = { fg = float_preview_bg, bg = float_preview_bg },
        FloatTitle                  = title(colors.base0D, float_bg),
        FloatTitleFocus             = title(colors.base0D, float_input_bg),
        FloatTitleMuted             = float_title_muted,
        FloatFooter                 = { fg = colors.base04, bg = float_bg },

        ----------------------------------------------------------------------
        --                        indent blank line                         --
        ----------------------------------------------------------------------
        NonText                     = "IndentBlanklineChar",
        IndentLine                  = { fg = colors.base03 },
        IndentLineCurrent           = { fg = darken(colors.base04, .35) },

        ----------------------------------------------------------------------
        --                             Whichkey                             --
        ----------------------------------------------------------------------
        WhichKeyNormal              = "NormalFloat",
        WhichKeyBorder              = "FloatBorder",
        WhichKeyTitle               = "FloatTitle",

        ----------------------------------------------------------------------
        --                               git                                --
        ----------------------------------------------------------------------
        GitSignsCurrentLineBlame    = { fg = colors.base03, bg = dbg010 },
        GitSignHunkPreviewNormal    = "FloatSurfacePreview",
        GitSignHunkPreviewBorder    = "FloatBorderPreview",
        GitSignsChange              = { fg = colors.base0C },
        GitSignsUntracked           = { fg = colors.base0A },
        GitSignsUntrackedLn         = "GitSignsUntracked",
        GitSignsUntrackedNr         = "GitSignsUntracked",

        ----------------------------------------------------------------------
        --                             NeoTree                              --
        ----------------------------------------------------------------------
        NeoTreeFloatNormal          = "NormalFloat",
        NeoTreeFloatBorder          = "FloatBorder",
        NeoTreeFloatTitle           = "FloatTitle",
        NeoTreeModified             = { fg = colors.base09 },

        -- NeoTree git signs
        NeoTreeGitAdded             = "GitSignsAdd",
        NeoTreeGitConflict          = { fg = colors.base0E },
        NeoTreeGitDeleted           = "GitSignsDelete",
        NeoTreeGitIgnored           = { fg = colors.base04 },
        NeoTreeGitModified          = "GitSignsChange",
        NeoTreeGitUnstaged          = { fg = colors.base09 },
        NeoTreeGitUntracked         = "GitSignsUntracked",
        NeoTreeGitStaged            = { fg = colors.base0B },

        -- inactive buffer
        NeoTreeTabInactive          = { fg = colors.base03, bg = dbg015 },
        NeoTreeTabSeparatorInactive = { fg = dbg015, bg = dbg015 },
        NeoTreeTabSeparatorActive   = { bg = colors.base00, fg = colors.base00 },

        ----------------------------------------------------------------------
        --                          Snacks.nvim                             --
        ----------------------------------------------------------------------
        SnacksPickerNormal          = "NormalFloat",
        SnacksPickerBorder          = "FloatBorder",
        SnacksPickerTitle           = "FloatTitle",
        SnacksPickerList            = "NormalFloat",
        SnacksPickerListBorder      = "FloatBorder",
        SnacksPickerListTitle       = title(colors.base04, float_bg),
        SnacksPickerListCursorLine  = "PmenuSel",
        SnacksPickerPreview         = "FloatSurfacePreview",
        SnacksPickerPreviewBorder   = "FloatBorderPreview",
        SnacksPickerPreviewTitle    = "FloatTitleMuted",
        SnacksPickerInput           = "FloatSurfaceInput",
        SnacksPickerInputBorder     = "FloatBorderFocus",
        SnacksPickerInputTitle      = "FloatTitleFocus",
        SnacksPickerPrompt          = { fg = colors.base0D, bg = float_input_bg },
        SnacksPickerToggle          = title(colors.base0C, float_input_bg),
        SnacksPickerDir             = { fg = colors.base04 },
        SnacksPickerTotals          = { fg = colors.base03 },

        SnacksInputNormal           = "FloatSurfaceInput",
        SnacksInputBorder           = "FloatBorderFocus",
        SnacksInputTitle            = "FloatTitleFocus",
        SnacksInputIcon             = { fg = colors.base0D, bg = float_input_bg },

        SnacksNotifierInfo          = "NormalFloat",
        SnacksNotifierWarn          = "NormalFloat",
        SnacksNotifierError         = "NormalFloat",
        SnacksNotifierDebug         = "NormalFloat",
        SnacksNotifierTrace         = "NormalFloat",
        SnacksNotifierBorderInfo    = { fg = colors.base0B, bg = float_bg },
        SnacksNotifierBorderWarn    = { fg = colors.base0A, bg = float_bg },
        SnacksNotifierBorderError   = { fg = colors.base08, bg = float_bg },
        SnacksNotifierBorderDebug   = { fg = colors.base0C, bg = float_bg },
        SnacksNotifierBorderTrace   = { fg = colors.base0C, bg = float_bg },
        SnacksNotifierTitleInfo     = title(colors.base0B, float_bg),
        SnacksNotifierTitleWarn     = title(colors.base0A, float_bg),
        SnacksNotifierTitleError    = title(colors.base08, float_bg),
        SnacksNotifierTitleDebug    = title(colors.base0C, float_bg),
        SnacksNotifierTitleTrace    = title(colors.base0C, float_bg),
        SnacksNotifierIconInfo      = { fg = colors.base0B, bg = float_bg },
        SnacksNotifierIconWarn      = { fg = colors.base0A, bg = float_bg },
        SnacksNotifierIconError     = { fg = colors.base08, bg = float_bg },
        SnacksNotifierIconDebug     = { fg = colors.base0C, bg = float_bg },
        SnacksNotifierIconTrace     = { fg = colors.base0C, bg = float_bg },
        SnacksNotifierFooterInfo    = "FloatFooter",
        SnacksNotifierFooterWarn    = "FloatFooter",
        SnacksNotifierFooterError   = "FloatFooter",
        SnacksNotifierFooterDebug   = "FloatFooter",
        SnacksNotifierFooterTrace   = "FloatFooter",
        SnacksNotifierHistory       = "NormalFloat",
        SnacksNotifierHistoryBorder = "FloatBorder",
        SnacksNotifierHistoryTitle  = "FloatTitle",
        SnacksNotifierHistoryDateTime = "FloatFooter",

        SnacksDashBoardDesc         = { fg = darken(colors.base04, 0.3) },
        SnacksDashBoardIcon         = { fg = colors.base0D },
        SnacksDashBoardDir          = "SnacksDashBoardDesc",


        ----------------------------------------------------------------------
        --                               Blink                              --
        ----------------------------------------------------------------------
        PmenuSel                    = { bg = float_sel, fg = nil },
        Pmenu                       = "NormalFloat",
        PmenuSbar                   = { bg = float_bg },
        PmenuThumb                  = { bg = colors.base02 },

        BlinkCmpKind                = { fg = colors.base0D },
        BlinkCmpKindVariable        = { fg = colors.base08 },
        BlinkCmpKindText            = { fg = colors.base09 },
        BlinkCmpKindMethod          = { fg = colors.base0D },
        BlinkCmpKindFunction        = { fg = colors.base0D },
        BlinkCmpKindConstructor     = { fg = colors.base0A },
        BlinkCmpKindField           = { fg = colors.base0D },
        BlinkCmpKindClass           = { fg = colors.base0A },
        BlinkCmpKindInterface       = { fg = colors.base0A },
        BlinkCmpKindModule          = { fg = colors.base08 },
        BlinkCmpKindProperty        = { fg = colors.base0D },
        BlinkCmpKindValue           = { fg = colors.base09 },
        BlinkCmpKindEnum            = { fg = colors.base0A },
        BlinkCmpKindKeyword         = { fg = colors.base0E },
        BlinkCmpKindSnippet         = { fg = colors.base0B },
        BlinkCmpKindFile            = { fg = colors.base0D },
        BlinkCmpKindEnumMember      = { fg = colors.base0C },
        BlinkCmpKindConstant        = { fg = colors.base09 },
        BlinkCmpKindStruct          = { fg = colors.base0A },
        BlinkCmpKindTypeParameter   = { fg = colors.base0A },
        BlinkCmpMenu                = "NormalFloat",
        BlinkCmpMenuBorder          = "FloatBorder",
        BlinkCmpMenuSelection       = "PmenuSel",
        BlinkCmpDoc                 = "FloatSurfaceInput",
        BlinkCmpDocBorder           = { fg = float_input_bg, bg = float_input_bg },
        BlinkCmpDocSeparator        = { fg = float_sep, bg = float_input_bg },
        BlinkCmpDocCursorLine       = "PmenuSel",
        BlinkCmpSignatureHelp       = "NormalFloat",
        BlinkCmpSignatureHelpBorder = "FloatBorder",

        ----------------------------------------------------------------------
        --                             sidekick                             --
        ----------------------------------------------------------------------
        SidekickChat            = "Normal",

        ----------------------------------------------------------------------
        --                            LSP Config                            --
        ----------------------------------------------------------------------
        LspWinHoverNormal       = "NormalFloat",
        LspWinHoverBorder       = "FloatBorder",
        LspWinHoverTitle        = "FloatTitle",
        LspWinSignatureTitle    = title(colors.base0C, float_bg),

        LspWinDiagnosticsNormal = "NormalFloat",
        LspWinDiagnosticsBorder = { fg = colors.base0A, bg = float_bg },
        LspWinDiagnosticsTitle  = title(colors.base0A, float_bg),

        LspWinCodeActionTitle   = "FloatTitleFocus",
        LspWinCodeActionBorder  = "FloatBorderFocus",

        LspInlayHint            = { fg = darken(colors.base04, .3), blend = 50 },


        ----------------------------------------------------------------------
        --                             Outline                              --
        ----------------------------------------------------------------------
        OutlinePreviewNormal = "FloatSurfacePreview",
        FocusedSymbol        = { bg = colors.base01, fg = "None" },

        ----------------------------------------------------------------------
        --                             DAP-UI                               --
        ----------------------------------------------------------------------
        DapUIFloatNormal     = "NormalFloat",
        DapUIFloatBorder     = "FloatBorder",

        ----------------------------------------------------------------------
        --                          Lazy & Mason                            --
        ----------------------------------------------------------------------
        LazyNormal           = "NormalFloat",
        MasonNormal          = "NormalFloat",

        ----------------------------------------------------------------------
        --                             ADE.nvim                             --
        ----------------------------------------------------------------------
        AdeFloatNormal       = "NormalFloat",
        AdeFloatBorder       = "FloatBorder",
        AdeFloatTitle        = "FloatTitle",
        AdeFloatSelection    = "PmenuSel",
        AdeInlinePrompt      = "FloatSurfaceInput",
        AdeInlineBorder      = "FloatBorderFocus",
        AdeInlineTitle       = "FloatTitleFocus",

        ----------------------------------------------------------------------
        --                              Noice                               --
        ----------------------------------------------------------------------
        NoiceCmdlinePopup                 = "FloatSurfaceInput",
        NoiceCmdlinePopupBorder           = "FloatBorderFocus",
        NoiceCmdlinePopupBorderCmdline    = "NoiceCmdlinePopupBorder",
        NoiceCmdlinePopupBorderSearch     = "NoiceCmdlinePopupBorder",
        NoiceCmdlinePopupBorderFilter     = "NoiceCmdlinePopupBorder",
        NoiceCmdlinePopupBorderLua        = "NoiceCmdlinePopupBorder",
        NoiceCmdlinePopupBorderHelp       = "NoiceCmdlinePopupBorder",
        NoiceCmdlinePopupBorderInput      = "NoiceCmdlinePopupBorder",
        NoiceCmdlinePopupTitle            = "FloatTitleFocus",
        NoiceCmdlinePopupTitleCmdline     = "NoiceCmdlinePopupTitle",
        NoiceCmdlinePopupTitleSearch      = "NoiceCmdlinePopupTitle",
        NoiceCmdlinePopupTitleFilter      = "NoiceCmdlinePopupTitle",
        NoiceCmdlinePopupTitleLua         = "NoiceCmdlinePopupTitle",
        NoiceCmdlinePopupTitleHelp        = "NoiceCmdlinePopupTitle",
        NoiceCmdlinePopupTitleInput       = "NoiceCmdlinePopupTitle",
        NoiceCmdlineIcon                  = { fg = colors.base0D, bg = float_input_bg },
        NoicePopupmenu                    = "NormalFloat",
        NoicePopupmenuBorder              = "FloatBorder",
        NoicePopupmenuSelected            = "PmenuSel",
        NoiceConfirm                      = "NormalFloat",
        NoiceConfirmBorder                = { fg = colors.base0B, bg = float_bg },
        NoiceConfirmTitle                 = title(colors.base0B, float_bg),
        NoiceSplit                        = "Normal",
        NoiceVirtualText                  = { fg = darken(colors.base09, .25) },

        -- for cmdlineview
        NoiceCmdlineIconCmdline           = { fg = colors.base0D, bg = float_input_bg },
        NoiceCmdlineIconLua               = "NoiceCmdlineIconCmdline",
        NoiceCmdlineIconHelp              = "NoiceCmdlineIconCmdline",

        ----------------------------------------------------------------------
        --                         Rainbow delemers                         --
        ----------------------------------------------------------------------
        RainbowDelimiterRed               = { fg = colors.base08 },
        RainbowDelimiterYellow            = { fg = colors.base0A },
        RainbowDelimiterBlue              = { fg = colors.base0D },
        RainbowDelimiterOrange            = { fg = colors.base09 },
        RainbowDelimiterGreen             = { fg = colors.base0B },
        RainbowDelimiterViolet            = { fg = colors.base0E },
        RainbowDelimiterCyan              = { fg = colors.base0C },

        ----------------------------------------------------------------------
        --                        winbar and dropbar                        --
        ----------------------------------------------------------------------
        WinBar                            = { fg = darken(colors.base05, 0.25) },
        DropBarIconUISeparator            = "WinBar",
        DropBarIconUIIndicator            = "DropBarIconUISeparator",
        DropBarMenuNormalFloat            = "NormalFloat",
        DropBarMenuFloatBorder            = "FloatBorder",
        DropBarMenuCurrentContext         = "PmenuSel",
        DropBarMenuHoverEntry             = "PmenuSel",
        DropBarMenuHoverIcon              = "WinBar",
        DropBarMenuSbar                   = "PmenuSbar",
        DropBarMenuThumb                  = "PmenuThumb",

        ----------------------------------------------------------------------
        --                          LightBulbSign                           --
        ----------------------------------------------------------------------
        LightBulbSign                     = { fg = colors.base0A },

        ----------------------------------------------------------------------
        --                            ToggleTerm                            --
        ----------------------------------------------------------------------
        ToggleTermTitle                   = { fg = colors.base04 },

        ----------------------------------------------------------------------
        --                             Lazygit                              --
        ----------------------------------------------------------------------
        LazygitActiveBorderColor          = { fg = colors.base0B },
        LazygitCherryPickedCommitBgColor  = { fg = colors.base00 },
        LazygitCherryPickedCommitFgColor  = { fg = colors.base0B },
        LazygitDefaultFgColor             = { fg = colors.base06 },
        LazygitInactiveBorderColor        = { fg = colors.base04 },
        LazygitOptionsTextColor           = { fg = colors.base0D },
        LazygitSearchingActiveBorderColor = { fg = colors.base0D },
        LazygitSelectedLineBgColor        = { bg = colors.base0D }, -- set to `default` to have no background colour
        LazygitUnstagedChangesColor       = { fg = colors.base08 },
    }
end

function M.set()
    require("themes.colors.manager").set_hl(M.define())
end

return M
