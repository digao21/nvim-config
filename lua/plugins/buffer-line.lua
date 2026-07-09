return {
    'akinsho/bufferline.nvim',
    dir = "~/git/bufferline.nvim",
    version = "*",
    lazy = false,
    opts = {
        options = {
            always_show_bufferline = true
        }
    },
    keys = {
        {"<C-h>", "<cmd>BufferLineCyclePrev<cr>", mode = {'n'}, desc = "Change to left buffer"},
        {"<C-l>", "<cmd>BufferLineCycleNext<cr>", mode = {'n'}, desc = "Change to right buffer"},
        {"<C-j>", "<cmd>BufferLineMovePrev<cr>", mode = {'n'}, desc = "Move buffer to the left"},
        {"<C-k>", "<cmd>BufferLineMoveNext<cr>", mode = {'n'}, desc = "Move buffer to the right"},
        {"<C-d>", "<cmd>BufferLineClose<cr>", mode = {'n'}, desc = "Close current buffer"}
    }
}
