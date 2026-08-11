return {
    'digao21/buffer-list',
--    enabled = true,
    dir = "~/git/buffer-list",
    version = "*",
    lazy = false,
    keys = {
        {"<C-h>", "<cmd>BufferList move-left<cr>", mode = {'n'}, desc = "Change to left buffer"},
        {"<C-l>", "<cmd>BufferList move-right<cr>", mode = {'n'}, desc = "Change to right buffer"},
        {"<C-j>", "<cmd>BufferList swap-left<cr>", mode = {'n'}, desc = "Move buffer to the left"},
        {"<C-k>", "<cmd>BufferList swap-right<cr>", mode = {'n'}, desc = "Move buffer to the right"},
        {"<C-d>", "<cmd>BufferList delete<cr>", mode = {'n'}, desc = "Close current buffer"}
    }
}
