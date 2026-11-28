return {
    {
        -- 插件自身已做懒加载，官方建议不要交给 lazy.nvim 延迟；需在配色之后加载
        'OXY2DEV/markview.nvim',
        lazy = false,
        priority = 200,
        opts = {
            preview = { enable = false },
        },
    },
    {
        '3rd/image.nvim',
        build = false,
        ft = { 'markdown', 'vimwiki', 'typst' },
        event = {
            'BufReadPre *.png',
            'BufReadPre *.jpg',
            'BufReadPre *.jpeg',
            'BufReadPre *.gif',
            'BufReadPre *.webp',
            'BufReadPre *.avif',
        },
        config = function()
            require('config.images').setup()
        end,
    },
}
