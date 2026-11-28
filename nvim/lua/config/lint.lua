-- nvim-lint 配置（由 lua/plugins/format-lint.lua 按文件类型加载）
local M = {}

local ready = false

local function setup()
    local mason = require('mason')
    if not mason.has_setup then
        mason.setup()
    end

    require('lint').linters_by_ft = {
        markdown = { 'markdownlint-cli2' },
        c = { 'clang-tidy' },
        cpp = { 'clang-tidy' },
    }

    require('mason-nvim-lint').setup({
        automatic_installation = {
            exclude = { 'clang-tidy' },
        },
    })
end

function M.setup()
    if ready then
        return
    end

    local ok, err = pcall(setup)
    if not ok then
        vim.schedule(function()
            vim.notify('Lint setup failed: ' .. tostring(err), vim.log.levels.ERROR)
        end)
        return
    end

    ready = true
end

function M.lint()
    if vim.bo.modifiable then
        require('lint').try_lint(nil, { ignore_errors = true })
    end
end

vim.api.nvim_create_autocmd('BufWritePost', {
    group = vim.api.nvim_create_augroup('UserLint', { clear = true }),
    pattern = { '*.md', '*.markdown' },
    callback = M.lint,
})

return M
