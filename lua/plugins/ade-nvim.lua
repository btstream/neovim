return {
    "btstream/ade.nvim",
    -- dir = "/home/lzc/Development/project_for_opensource/acp.nvim",
    -- dev = true,
    -- dependencies = { "folke/edgy.nvim" }, -- 可选，但推荐
    build = function()
        require("ade.service.install").run()
    end,
    enabled = function()
        return vim.fn.executable("opencode") == 1 or
            vim.fn.executable("claude") == 1 or
            vim.fn.executable("pi")
    end,
    cmd = { "Ade", "AdeLog", "AdeDebug" },
    keys = {
        {
            mode = { "n" },
            "<leader>ac",
            "<cmd>Ade<CR>",
            desc = "open sidebar",
        },
        {
            mode = { "n", "i" },
            "<C-k><C-a>",
            "<cmd>Ade<CR>",
            desc = "open ADE sidebar",
        },
    },
    opts = {
        backend = "service",
        -- service = {
        --     path = "~/Development/projects_for_opensource/acp.nvim/service/target/release/nvim_ade_server"
        -- },
        transport = {
            prompt_timeout = 0
        },
        layout = {
            backend = "external",
        },
        ui = {
            choice = {
                border = require("themes.borders").solid,
            },
            render = {
                lazy_syntax = true,
                pagination = { enabled = true },
            },
        },
        inline = {
            window = {
                border = require("themes.borders").left_bar,
            },
        },
        completion = {
            files = {
                backend = "fd"
            }
        }
    }
}
