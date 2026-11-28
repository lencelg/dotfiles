-- lazy.nvim 引导：首次启动时自动克隆，插件声明见 lua/plugins/
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'

if not vim.uv.fs_stat(lazypath) then
    local out = vim.fn.system({
        'git',
        'clone',
        '--filter=blob:none',
        '--branch=stable',
        'https://github.com/folke/lazy.nvim.git',
        lazypath,
    })
    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            { 'Failed to clone lazy.nvim:\n', 'ErrorMsg' },
            { out, 'WarningMsg' },
            { '\nPress any key to exit...' },
        }, true, {})
        vim.fn.getchar()
        os.exit(1)
    end
end

vim.opt.rtp:prepend(lazypath)

require('lazy').setup({
    spec = {
        { import = 'plugins' },
    },

    -- 安装插件期间使用的配色
    install = { colorscheme = { 'catppuccin-mocha', 'habamax' } },

    checker = { enabled = false },
    change_detection = { notify = false },

    performance = {
        rtp = {
            disabled_plugins = { 'gzip', 'tar', 'zip', 'tohtml', 'tutor' },
        },
    },
})
