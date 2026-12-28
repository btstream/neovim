local borders = require("themes.borders")

return {
    layout = {
        backdrop = 60,
        box = "vertical",
        width = 0.85,
        min_width = 60,
        height = 0.85,
        min_height = 24,
        { win = "input", height = 1, title = "{flags} {title}", title_pos = "center", border = borders.left_bar },
        {
            win = "list",
            border = borders.solid,
            wo = {
                statuscolumn = " ",
            },
        },
        {
            win = "preview",
            border = borders.solid,
            height = 0.45,
            title = "{preview}",
            title_pos = "left",
            wo = {
                number = false,
                statuscolumn = "   ",
                winbar = "",
            },
        },
    },
}
