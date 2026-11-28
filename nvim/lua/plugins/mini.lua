return {
    {
        'nvim-mini/mini.nvim',
        version = false,
        event = 'VimEnter',
        config = function()
            require('config.mini').setup()
        end,
    },
    {
        'nvim-mini/mini.starter',
        version = '*',
        lazy = false,
        priority = 100,
        config = function()
            require('config.starter')
        end,
    },
}
