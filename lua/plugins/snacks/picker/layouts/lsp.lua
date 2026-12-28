local borders = require("themes.borders")

return {
    layout = {
        backdrop = 60,
        relative = "editor",
        box = "horizontal",
        width = 0.8,
        min_width = 120,
        height = 0.6,
        {
            win = "preview",
            border = borders.solid,
            title = "{preview}",
            title_pos = "left",
            width = 0.7,
            wo = {
                winbar = ""
            },
        },
        {
            box = "vertical",
            {
                win = "input",
                height = 1,
                border = borders.left_bar,
                title = "{flags} {title}",
                title_pos = "center",
            },
            {
                win = "list",
                border = borders.solid,
            }
        }
    }
}
