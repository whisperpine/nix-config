local M = {}

-- Hide noisy notifications (migrated from the old noice.nvim routes).
local ignored_notifications = {
  "Config Change Detected. Reloading...",
  "No code actions available",
  "Empty hover response",
  "No signature help available",
  "No information available",
  "No diagnostics found",
  "No changes found",
  "Nothing currently selected",
  "All parsers are up-to-date!",
  "Formatter failed.",
  "response of request method textDocument/definition is empty",
  'method "textDocument/hover" is not supported',
  'method "textDocument/signatureHelp" is not supported',
  "method textDocument/signatureHelp is not supported",
  "Client marksman quit with exit code 1 and signal 0",
  "man.lua: no manual entry for",
  "inotify:",
}

local function notifier_filter(notif)
  local text = (notif.title or "") .. "\n" .. (notif.msg or "")
  for _, message in ipairs(ignored_notifications) do
    if text:find(message, 1, true) then
      return false
    end
  end
  return true
end

-- Minimal-style notifier with icon on the right, but keeping a solid border.
local function minimal_solid(buf, notif, ctx)
  ctx.opts.border = "solid"
  local whl = ctx.opts.wo.winhighlight
  ctx.opts.wo.winhighlight = whl
    :gsub(ctx.hl.msg, "SnacksNotifierMinimal")
    :gsub(ctx.hl.border, "SnacksNotifierMinimal")
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, vim.split(notif.msg, "\n"))
  vim.api.nvim_buf_set_extmark(buf, ctx.ns, 0, 0, {
    virt_text = { { notif.icon, ctx.hl.icon } },
    virt_text_pos = "right_align",
  })
end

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
  notifier = {
    enabled = true,
    timeout = 5000,
    style = minimal_solid,
    filter = notifier_filter,
    margin = { right = 0 },
    gap = 1,
  },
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
  {
    "<leader>fn",
    function()
      require("snacks").picker.notifications()
    end,
    desc = "notification history",
  },
}

return M
