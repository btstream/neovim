local borders = require("themes.borders")

return {
    -- preview = false,
    layout = {
        backdrop = false,
        relative = "editor",
        width = 0.3,
        min_width = 80,
        height = 0.3,
        min_height = 3,
        box = "vertical",
        border = "none",
        {
            win = "input",
            height = 1,
            border = borders.left_bar,
            title = "{title}",
            title_pos = "center",
            wo = {
                winhighlight = "Normal:FloatSurfaceInput,NormalFloat:FloatSurfaceInput,FloatBorder:LspWinCodeActionBorder,FloatTitle:LspWinCodeActionTitle",
            },
        },
        {
            win = "list",
            border = borders.solid,
            wo = {
                winhighlight = "Normal:NormalFloat,NormalFloat:NormalFloat,FloatBorder:FloatBorder",
            },
        },
        -- { win = "preview", title = "{preview}", height = 0.4, border = "top" },
    },
}
