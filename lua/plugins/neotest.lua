return {
  "nvim-neotest/neotest",
  dependencies = {
    "nvim-neotest/nvim-nio",
    "nvim-lua/plenary.nvim",
    "antoinemadec/FixCursorHold.nvim",

    -- REQ: tree-sitter-cli
    "nvim-treesitter/nvim-treesitter",

    -- Adapters
    "nvim-neotest/neotest-jest",
    "nvim-neotest/neotest-plenary"
  },

  keys = {
      {"<leader>tt", function() require("neotest").summary.toggle() end, mode = {"n"}, desc = "Open test summary"},
      {"<leader>tr", function() require("neotest").run.run() end, mode = {"n"}, desc = "Open test summary"},
      {"<leader>tdr", function() require("neotest").run.run({strategy = "dap"}) end, mode = {"n"}, desc = "Open test summary"},
      {"<leader>tf", function() require("neotest").run.run(vim.fn.expand("%")) end, mode = {"n"}, desc = "Open test summary"},
      {"<leader>tdf", function() require("neotest").run.run({vim.fn.expand("%"), strategy = "dap"}) end, mode = {"n"}, desc = "Open test summary"}
  },

  config = function()
    require("nvim-treesitter").install {"javascript", "typescript", "lua"}

    require("neotest").setup({
      adapters = {
        require("neotest-jest")({
          jestCommand = "npm test --",
          jestArguments = function(defaultArguments)
            return defaultArguments
          end,
          jestConfigFile = "jest.config.ts",
          env = { CI = true },
          cwd = function()
            return vim.fn.getcwd()
          end,
          isTestFile = require("neotest-jest.jest-util").defaultIsTestFile,
        }),
        require("neotest-plenary")({
            min_init = "./tests/minimal_init.lua"
        })
      }
    })
  end,
}
