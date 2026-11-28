return {
    {
        'stevearc/conform.nvim',
        event = { 'BufWritePre' },
        cmd = { 'ConformInfo' },
        opts = {
            formatters_by_ft = {
                markdown = { 'markdownlint-cli2' },
                c = { 'clang-format' },
                cpp = { 'clang-format' },
                java = { 'clang-format' },
            },
            format_on_save = {
                timeout_ms = 500,
                lsp_format = 'fallback',
            },
        },
    },
    {
        'mfussenegger/nvim-lint',
        ft = { 'markdown', 'c', 'cpp' },
        dependencies = {
            'mason-org/mason.nvim',
            'rshkarin/mason-nvim-lint',
        },
        config = function()
            require('config.lint').setup()
        end,
    },
}
