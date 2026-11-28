-- LSP 配置（由 lua/plugins/lsp.lua 在首次打开相关文件类型时加载）
local M = {}

local function setup()
    local mason = require('mason')
    if not mason.has_setup then
        mason.setup()
    end

    require('mason-lspconfig').setup({
        ensure_installed = { 'lua_ls', 'pyright', 'clangd', 'jdtls' },
        -- 由下方显式 enable，避免 mason 抢在自定义配置前启动默认配置
        automatic_enable = false,
    })

    vim.lsp.config('lua_ls', {
        settings = {
            Lua = {
                diagnostics = { globals = { 'vim' } },
            },
        },
    })
    vim.lsp.config('pyright', {})
    vim.lsp.config('clangd', {})
    vim.lsp.config('jdtls', {
        cmd = { 'jdtls' },

        filetypes = { 'java' },

        root_markers = {
            'mvnw',
            'gradlew',
            'pom.xml',
            'build.gradle',
            'settings.gradle',
            '.git',
        },

        settings = {
            java = {
                configuration = {
                    updateBuildConfiguration = 'interactive',
                },
            },
        },
    })
    vim.lsp.enable({ 'lua_ls', 'pyright', 'clangd', 'jdtls' })

    vim.diagnostic.config({ virtual_text = true })
end

function M.setup()
    local ok, err = pcall(setup)
    if not ok then
        vim.schedule(function()
            vim.notify('LSP setup failed: ' .. tostring(err), vim.log.levels.ERROR)
        end)
    end
end

vim.lsp.config['tinymist'] = {
    cmd = { 'tinymist' },
    filetypes = { 'typst' },
    settings = {
        exportPdf = 'onSave',
    },
}

local reclaim_group = vim.api.nvim_create_augroup('lsp-reclaim', { clear = true })

-- 最后一个关联 buffer 关闭后延迟停止，避免切换 buffer 时反复启停
vim.api.nvim_create_autocmd('LspDetach', {
    group = reclaim_group,
    callback = function()
        vim.defer_fn(function()
            for _, client in ipairs(vim.lsp.get_clients()) do
                if not client:is_stopped() and next(client.attached_buffers) == nil then
                    -- 优雅退出最多等 5s，卡住则强制结束
                    client:stop(5000)
                end
            end
        end, 1500)
    end,
})

return M
