local M = {}

M = {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
}

M.init = function()
  require("configs.snacks-indent").setup()
end

M.opts = {
  -- image = { enabled = true }, -- image viewer using Kitty Graphics Protocol
  -- bigfile = { enabled = true }, -- prevents LSP attaching to bigfile
  indent = {
    enabled = true,
    indent = { char = "│", hl = "SnacksIndent" },
    scope = {
      enabled = true,
      char = "│",
      hl = "SnacksIndentScope",
      underline = false,
    },
    chunk = { enabled = false },
    animate = { enabled = false },
  },
  input = { enabled = true }, -- better `vim.ui.input` (e.g. when renaming)
  picker = { enabled = true, prompt = "" }, -- a modern fuzzy-finder akin to telescope
  scope = { enabled = true }, -- scope detection based on treesitter or indent
  -- words = { enabled = true, debounce = 50 }, -- auto-show LSP references and quickly navigate between them
  gh = { enabled = true }, -- github cli integration
}

M.keys = {
  {
    "<leader>gi",
    function()
      require("snacks").picker.gh_issue()
    end,
    desc = "github issues (open)",
  },
  {
    "<leader>gI",
    function()
      require("snacks").picker.gh_issue { state = "all" }
    end,
    desc = "github issues (all)",
  },
  {
    "<leader>gp",
    function()
      require("snacks").picker.gh_pr()
    end,
    desc = "github pull requests (open)",
  },
  {
    "<leader>gP",
    function()
      require("snacks").picker.gh_pr { state = "all" }
    end,
    desc = "github pull requests (all)",
  },
}

return M
