return {
    "rebelot/heirline.nvim",
    event = "User LazyVimStarted",
    opts = function()
        return {
            statusline = require("plugins.heirline.statusline"),
        }
    end,
    config = function(_, opts)
        local get_heirline_color = require("themes.heirline").get_heirline_color
        opts = vim.tbl_extend("keep", opts, {
            opts = { colors = get_heirline_color() },
        })

        vim.api.nvim_create_autocmd("ColorScheme", {
            callback = function()
                require("heirline.utils").on_colorscheme(get_heirline_color)
            end,
        })
        require("heirline").setup(opts)
    end,
}
