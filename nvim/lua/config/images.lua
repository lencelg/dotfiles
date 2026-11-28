-- image.nvim 配置（由 lua/plugins/markdown.lua 按文件类型/扩展名加载）
local M = {}

local ready = false

function M.setup()
    if ready then
        return
    end

    local ok, err = pcall(function()
        require('image').setup({
            backend = 'kitty',
            processor = 'magick_cli',

            integrations = {
                markdown = { enabled = true },
                typst = { enabled = true },
            },

            max_width = 100,
            max_height = 12,
            max_height_window_percentage = 50,

            window_overlap_clear_enabled = true,
            window_overlap_clear_ft_ignore = { 'cmp_menu', 'cmp_docs', 'blink-cmp-menu', '' },

            editor_only_render_when_focused = false,
            tmux_show_only_in_active_window = false,

            hijack_file_patterns = { '*.png', '*.jpg', '*.jpeg', '*.gif', '*.webp', '*.avif' },
        })
    end)
    if not ok then
        vim.schedule(function()
            vim.notify('image.nvim setup failed: ' .. tostring(err), vim.log.levels.ERROR)
        end)
        return
    end

    ready = true
end

return M
