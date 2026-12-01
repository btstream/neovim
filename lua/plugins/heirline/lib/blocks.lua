-- Reusable visual primitives: terminal-aware separators, powerline pills,
-- and icon+count badge builders.
local termapp = require("utils.os.terminal")
local conditions = require("plugins.heirline.lib.conditions")

local M = {}

local function resolve_block_glyph(full, iterm, fallback)
    if termapp.is_fully_supported() then
        return full
    end
    if termapp.is_iterm() then
        return iterm
    end
    return fallback
end

M.glyphs = {
    right = "╲",
    left = "╱",
    right_block = resolve_block_glyph("\u{e0b8}", "\u{e0c8}", "🭀"),
    left_block = resolve_block_glyph("\u{e0ba}", "\u{e0ca}", "🭋"),
}

--- Build a separator component that dynamically respects `show_separators`.
---@param opts? { dir?: "right"|"left", char?: string, block?: boolean, hl?: table|function, condition?: function, update?: any }
---@return table
function M.separator(opts)
    opts = opts or {}
    local dir = opts.dir or "right"
    local is_block = opts.block == true

    local glyph = opts.char
    if not glyph then
        if is_block then
            glyph = dir == "left" and M.glyphs.left_block or M.glyphs.right_block
        else
            glyph = dir == "left" and M.glyphs.left or M.glyphs.right
        end
    end

    local default_hl = is_block and { fg = "grey", bg = "gray" } or { fg = "LightGray" }
    local hl_spec = opts.hl or default_hl

    local component = {
        provider = function()
            -- only an explicit `false` blanks the separator
            if conditions.show_separators() == false then
                return " "
            end
            return glyph
        end,
        hl = function(self)
            if conditions.show_separators() == false then
                return is_block and { bg = "gray" } or nil
            end
            if type(hl_spec) == "function" then
                return hl_spec(self)
            end
            return hl_spec
        end,
    }

    if opts.condition then
        component.condition = opts.condition
    end
    if opts.update then
        component.update = opts.update
    end

    return component
end

--- Build a leading-space + thin separator group (e.g. between adjacent inline stats).
---@param opts? { dir?: "right"|"left", char?: string, hl?: table|function, condition?: function, update?: any }
---@return table
function M.inline_separator(opts)
    opts = opts or {}
    return {
        condition = opts.condition,
        update = opts.update,
        { provider = " " },
        M.separator({
            dir = opts.dir,
            char = opts.char,
            hl = opts.hl,
        }),
    }
end

--- Wrap child components in a shaded powerline pill with a slanted edge block.
---@param opts table Array part holds children; named fields: side ("left"|"right"), bg, condition, update, init
---@return table
function M.pill(opts)
    local bg = opts.bg or "grey"
    local side = opts.side or "right"
    local edge = M.separator({
        dir = side,
        block = true,
        hl = { fg = bg, bg = "gray" },
    })

    local pill = {
        init = opts.init,
        condition = opts.condition,
        update = opts.update,
        hl = function()
            if conditions.show_separators() then
                return { bg = bg }
            end
        end,
    }

    if side == "left" then
        table.insert(pill, edge)
    end
    for _, child in ipairs(opts) do
        table.insert(pill, child)
    end
    if side == "right" then
        table.insert(pill, edge)
    end

    return pill
end

--- Build a compact `" <icon> <count>"` badge that renders only when count > 0.
---@param opts { icon: string, hl: table|function, get: fun(self: table): integer? }
---@return table
function M.counter(opts)
    return {
        provider = function(self)
            return " " .. opts.icon .. " " .. opts.get(self)
        end,
        condition = function(self)
            return (opts.get(self) or 0) > 0
        end,
        hl = opts.hl,
    }
end

return M
