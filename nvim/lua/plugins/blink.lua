return {
    'saghen/blink.cmp',
    event = 'InsertEnter',
    dependencies = { 'saghen/blink.lib' },
    build = function()
        require('blink.cmp').build():pwait()
    end,
    config = function()
        require('blink.cmp').setup({
            keymap = { preset = 'super-tab' },
            sources = {
                default = { 'lsp', 'path', 'buffer' },
                providers = {
                    lsp = { name = 'LSP' },
                },
            },
            completion = { documentation = { auto_show = true } },
        })
    end,
}
