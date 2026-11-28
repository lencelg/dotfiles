-- mini.nvim 基础模块（由 lua/plugins/mini.lua 在 VimEnter 时加载）
local M = {}

local base_ready = false
local files_ready = false

local function ensure_base()
    if base_ready then
        return true
    end

    local ok, err = pcall(function()
        require('mini.pairs').setup()
        require('mini.tabline').setup()
        require('mini.icons').setup()
    end)
    if not ok then
        vim.schedule(function()
            vim.notify('mini.nvim setup failed: ' .. tostring(err), vim.log.levels.ERROR)
        end)
        return false
    end

    base_ready = true
    return true
end

function M.setup()
    ensure_base()
end

function M.open_files()
    if not ensure_base() then
        return
    end

    if not files_ready then
        require('mini.files').setup({
            mappings = {
                synchronize = 's',
            },
        })
        files_ready = true
    end

    require('mini.files').open()
end

return M
