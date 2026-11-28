-- 本地功能模块（不是远端插件，直接加载）
require('plugin.clipboard_image')
require('plugin.cpp_builder')
require('plugin.typst_clipboard_image')

require('config.options')      -- 基础选项（必须先于 lazy.nvim 设置 leader）
require('config.keymaps')      -- 快捷键
require('config.autocmds')     -- 自动命令
require('config.cd-navigator') -- cd 导航命令

require('config.lazy')         -- lazy.nvim 引导 + 插件声明（lua/plugins/）
