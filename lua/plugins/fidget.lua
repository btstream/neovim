return {
    "j-hui/fidget.nvim",
    event = { "LspAttach" },
    opts = {
        -- options
        notification = {
            window = {
                border = require("themes.borders").solid,
                winblend = 0,
                normal_hl = "NormalFloat",
                border_hl = "FloatBorder",
            },
        },
        progress = {
            poll_rate = 1,
            ignore_done_already = true,
            suppress_on_insert = true,
            ignore = { "efm", "null-ls" },
            display = {
                render_limit = 5,
                done_icon = "󰄬"
            }
        }
    },
}
