-- Top-level statusline dispatcher (`fallthrough = false` selects the first matching variant).
return {
    hl = { bg = "gray" },
    fallthrough = false,
    require("plugins.heirline.statusline.terminal"),
    require("plugins.heirline.statusline.special"),
    require("plugins.heirline.statusline.default"),
}
