return {
    {
        'nvim-telescope/telescope.nvim', version = '*',
        lazy = true,
        dependencies = {
            'nvim-lua/plenary.nvim',
            -- optional but recommended
            { 'nvim-telescope/telescope-fzf-native.nvim', build = 'cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release --target install' },
        },
        keys = {
            {'<leader>sf', '<cmd>Telescope find_files<cr>', mode = {'n'}, desc = 'Telescope find files'},
            {'<leader>sg', '<cmd>Telescope live_grep<cr>', mode = {'n'}, desc = 'Telescope live grep'},
            {'<leader>sb', '<cmd>Telescope buffers<cr>', mode = {'n'}, desc = 'Telescope buffers'},
            {'<leader>sh', '<cmd>Telescope help_tags<cr>', mode = {'n'}, desc = 'Telescope help tags'},
        }
    }
}
