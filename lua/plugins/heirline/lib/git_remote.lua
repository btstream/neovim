-- Async per-repository git remote hosting icon probe & cache.
local path = require("utils.os.path")

local M = {}

-- Branch glyph shown until the hosting platform is known (and whenever the
-- remote does not match a known platform).
local DEFAULT_ICON = "\u{e0a0}"

--- Fired after a remote probe finishes so heirline drops its frozen per-window
--- cache and re-runs the providers (`redrawstatus` alone only repaints stale cache).
M.REFRESH_EVENT = "HeirlineGitRemoteIcon"

---@type table<string, string>
local remote_icon_cache = {}

---@param remote_info string
---@return string
local function icon_for_remote(remote_info)
    if remote_info:match("gitlab") ~= nil then
        return "\u{f296}"
    end
    if remote_info:match("github%.com") ~= nil then
        return "\u{f02a4}"
    end
    if remote_info:match("codeberg%.org") ~= nil then
        return "\u{f330}"
    end
    return DEFAULT_ICON
end

---@param git_root_dir string
local function probe_remote_icon(git_root_dir)
    -- Seed with DEFAULT_ICON so repeated redraws don't spawn duplicate probes.
    remote_icon_cache[git_root_dir] = DEFAULT_ICON

    vim.system({ "git", "-C", git_root_dir, "remote", "-v" }, { text = true }, function(obj)
        local remote_info = obj.stdout or ""
        remote_icon_cache[git_root_dir] = icon_for_remote(remote_info)

        -- Callback runs in a fast event context; touch editor APIs on the main loop.
        vim.schedule(function()
            vim.api.nvim_exec_autocmds("User", { pattern = M.REFRESH_EVENT })
            if vim.o.laststatus ~= 0 then
                vim.cmd("redrawstatus")
            end
        end)
    end)
end

--- Walk parent directories of `buf` to locate its git repository root.
---@param buf? integer
---@return string?
function M.find_root(buf)
    local name = vim.api.nvim_buf_get_name(buf or 0)
    if name == "" then
        return nil
    end

    for dir in vim.fs.parents(vim.fs.normalize(name)) do
        -- `.git` is a directory in normal checkouts and a file in worktrees/submodules.
        if path.exists(path.join(dir, ".git")) then
            return dir
        end
    end
    return nil
end

--- Return the cached hosting-platform icon for `git_root_dir`, probing asynchronously once.
---@param git_root_dir? string
---@return string
function M.get_icon(git_root_dir)
    if not git_root_dir then
        return DEFAULT_ICON
    end

    local cached = remote_icon_cache[git_root_dir]
    if cached then
        return cached
    end

    probe_remote_icon(git_root_dir)
    return DEFAULT_ICON
end

return M
