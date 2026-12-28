-------------------------------
--utils functions from base16
-------------------------------
-- local hex_re = vim.regex("#\\x\\x\\x\\x\\x\\x")
local HEX_DIGITS = {
    ["0"] = 0,
    ["1"] = 1,
    ["2"] = 2,
    ["3"] = 3,
    ["4"] = 4,
    ["5"] = 5,
    ["6"] = 6,
    ["7"] = 7,
    ["8"] = 8,
    ["9"] = 9,
    ["a"] = 10,
    ["b"] = 11,
    ["c"] = 12,
    ["d"] = 13,
    ["e"] = 14,
    ["f"] = 15,
    ["A"] = 10,
    ["B"] = 11,
    ["C"] = 12,
    ["D"] = 13,
    ["E"] = 14,
    ["F"] = 15,
}

local function hex_to_rgb(hex)
    return HEX_DIGITS[string.sub(hex, 1, 1)] * 16 + HEX_DIGITS[string.sub(hex, 2, 2)],
        HEX_DIGITS[string.sub(hex, 3, 3)] * 16 + HEX_DIGITS[string.sub(hex, 4, 4)],
        HEX_DIGITS[string.sub(hex, 5, 5)] * 16 + HEX_DIGITS[string.sub(hex, 6, 6)]
end

local function rgb_to_hex(r, g, b)
    return bit.tohex(bit.bor(bit.lshift(r, 16), bit.lshift(g, 8), b), 6)
end

local color_scheme = nil
local function get_color_scheme(scheme)
    local style = scheme and scheme
    if scheme == nil then
        if vim.g.colors_name == nil or vim.g.colors_name == "default" then
            style = vim.tbl_get(require("settings"), "theme", "color_scheme")
        else
            local s, i = vim.g.colors_name:gsub("base16%-", "")
            if i ~= 0 then
                style = s
            else
                style = vim.tbl_get(require("settings"), "theme", "color_scheme") --require("settings").theme.color_scheme
            end
        end
    end
    style = style and style:gsub("^(harmonic)-(.*)", "%116-%2") or "material-darker"
    local ret = require("base16-colorscheme").colorschemes[style]
    return ret
end

local M = {}

function M.update()
    color_scheme = get_color_scheme()
end

function M.darken(hex, pct)
    pct = 1 - pct
    local r, g, b = hex_to_rgb(string.sub(hex, 2))
    r = math.floor(r * pct)
    g = math.floor(g * pct)
    b = math.floor(b * pct)
    return string.format("#%s", rgb_to_hex(r, g, b))
end

---Linear RGB blend from `hex1` toward `hex2` by `alpha` in [0, 1].
---@param hex1 string
---@param hex2 string
---@param alpha number
---@return string
function M.blend(hex1, hex2, alpha)
    local r1, g1, b1 = hex_to_rgb(string.sub(hex1, 2))
    local r2, g2, b2 = hex_to_rgb(string.sub(hex2, 2))
    local r = math.floor(r1 + (r2 - r1) * alpha + 0.5)
    local g = math.floor(g1 + (g2 - g1) * alpha + 0.5)
    local b = math.floor(b1 + (b2 - b1) * alpha + 0.5)
    r = math.max(0, math.min(255, r))
    g = math.max(0, math.min(255, g))
    b = math.max(0, math.min(255, b))
    return string.format("#%s", rgb_to_hex(r, g, b))
end

local function relative_luminance(hex)
    local r, g, b = hex_to_rgb(string.sub(hex, 2))
    local function channel(v)
        v = v / 255
        return v <= 0.03928 and (v / 12.92) or ((v + 0.055) / 1.055) ^ 2.4
    end
    return 0.2126 * channel(r) + 0.7152 * channel(g) + 0.0722 * channel(b)
end

---Return true when `hex` is a dark surface (relative luminance < 0.5).
---@param hex string
---@return boolean
function M.is_dark(hex)
    return relative_luminance(hex) < 0.5
end

---Pick whichever foreground (`dark_hex` or `light_hex`) has higher contrast on `bg_hex`.
---@param bg_hex string
---@param dark_hex string
---@param light_hex string
---@return string
function M.contrast_fg(bg_hex, dark_hex, light_hex)
    local l_bg = relative_luminance(bg_hex)
    local l_dark = relative_luminance(dark_hex)
    local l_light = relative_luminance(light_hex)
    local c_dark = (math.max(l_bg, l_dark) + 0.05) / (math.min(l_bg, l_dark) + 0.05)
    local c_light = (math.max(l_bg, l_light) + 0.05) / (math.min(l_bg, l_light) + 0.05)
    return c_dark >= c_light and dark_hex or light_hex
end

function M.set_hl(opts)
    for hl_group, scheme in pairs(opts) do
        if type(scheme) == "string" then
            vim.api.nvim_set_hl(0, hl_group, { link = scheme })
        end

        if type(scheme) == "table" then
            vim.api.nvim_set_hl(0, hl_group, scheme)
        end
    end
end

function M.colors(scheme)
    if scheme ~= nil then
        return get_color_scheme(scheme)
    end

    if color_scheme == nil then
        color_scheme = get_color_scheme()
    end

    return color_scheme
end

return M
