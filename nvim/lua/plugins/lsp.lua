return {
    {
        'mason-org/mason.nvim',
        cmd = { 'Mason', 'MasonInstall', 'MasonUninstall', 'MasonLog', 'MasonUpdate' },
        config = function()
            require('mason').setup()
        end,
    },
    {
        'neovim/nvim-lspconfig',
        ft = { 'lua', 'python', 'c', 'cpp', 'rust', 'java' },
        dependencies = {
            'mason-org/mason.nvim',
            'williamboman/mason-lspconfig.nvim',
        },
        config = function()
            require('config.lsp').setup()
        end,
    },
    {
        -- Rust 专用的 LSP 增强，自带懒加载，不要交给 lazy.nvim 延迟
        'mrcjkb/rustaceanvim',
        version = '^9',
        lazy = false,
        init = function()
            vim.g.rustaceanvim = {
                tools = { enable_clippy = true },
                server = { on_attach = function(client, bufnr) end },
            }
        end,
    },
}
