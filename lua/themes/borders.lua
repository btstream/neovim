---Shared borderless window presets.
---`solid` provides 1-cell pure-background padding with native title/footer support.
---`left_bar` adds a full-height left accent bar (`▌`) colored by the window's FloatBorder fg,
---while the remaining space cells paint seamlessly with the window's background.
local M = {}

M.solid = "solid"
M.left_bar = { "▌", " ", " ", " ", " ", " ", "▌", "▌" }

return M
