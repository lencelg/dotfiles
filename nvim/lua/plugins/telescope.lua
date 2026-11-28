return {
    'nvim-telescope/telescope.nvim',
    cmd = 'Telescope',
    keys = {
        {
            '<leader>ff',
            function() require('telescope.builtin').find_files() end,
            desc = 'Telescope find files',
        },
        {
            '<leader>fg',
            function() require('telescope.builtin').live_grep() end,
            desc = 'Telescope live grep',
        },
        {
            '<leader>fb',
            function() require('telescope.builtin').buffers() end,
            desc = 'Telescope buffers',
        },
        {
            '<leader>fh',
            function() require('telescope.builtin').help_tags() end,
            desc = 'Telescope help tags',
        },
        {
            '<leader>fd',
            function() require('telescope.builtin').diagnostics() end,
            desc = 'Telescope diagnostics',
        },
    },
    dependencies = {
        'nvim-lua/plenary.nvim',
        {
            'nvim-telescope/telescope-fzf-native.nvim',
            build = 'make',
        },
    },
    config = function()
        require('telescope').setup({
            extensions = {
                fzf = {
                    fuzzy = true,
                    override_generic_sorter = true,
                    override_file_sorter = true,
                    case_mode = 'smart_case',
                },
            },
        })

        require('telescope').load_extension('fzf')
    end,
}
