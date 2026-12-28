local borders = require("themes.borders")

return {
    layout = {
        backdrop = 60,
        box = "vertical",
        width = 0.7,
        min_width = 120,
        height = 0.8,
        { win = "input", height = 1, title = "{flags} {title}", title_pos = "center", border = borders.left_bar },
        {
            box = "horizontal",
            {
                win = "list",
                border = borders.solid,
                width = 0.4,
                wo = {
                    statuscolumn = " "
                }
            },
            {
                win = "preview",
                border = borders.solid,
                title = "{preview}",
                title_pos = "left",
                wo = {
                    number = false,
                    statuscolumn = "   ",
                    winbar = ""
                }
            }
        }
    },
}
