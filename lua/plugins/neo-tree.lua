return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    dir = "~/git/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons", -- optional, but recommended
    },
    lazy = false, -- neo-tree will lazily load itself
    keys = {
        {'<leader>f', '<cmd>Neotree toggle<cr>', mode = {'n'}, desc = 'Open / Close Neotree file explorer'}
    },
    ---@module 'neo-tree'
    ---@type neotree.Config
    opts = {
      filesystem = {
        follow_current_file = {
          enabled = true,
          leave_dirs_open = false
        }
      }
    }
  }
}
