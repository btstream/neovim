local os = require("utils.os")

local _servers = {
    "bashls",
    "ty",
    -- "basedpyright",
    "jdtls",
    "rust_analyzer",
    "jsonls",
    "cssls",
    "html",
    "vuels",
    "vimls",
    "lua-language-server",
    "fortls",
    "java-debug-adapter",
    "texlab",
    "efm",

    --formatter
    "xmlformatter",
    "prettierd",
    "yapf",
    "latexindent"
}

-- lemminx and clangd is not avaiable on arm platform
if os.arch() ~= "arm64" then
    table.insert(_servers, "lemminx")
    table.insert(_servers, "clangd")
end

require("mason").setup({
    ui = {
        border = require("themes.borders").solid,
        backdrop = 60,
    },
})
require("mason-tool-installer").setup({
    ensure_installed = _servers, -- ensure_installed,
    auto_update = true,
})

-- use a schedule to make task kwork in orders
require("mason-tool-installer").run_on_start()
