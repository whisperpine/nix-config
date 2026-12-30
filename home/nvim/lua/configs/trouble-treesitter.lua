-- Neovim >= 0.12 parses treesitter highlight ranges in the decoration provider's
-- `on_start` callback instead of `on_win`. trouble.nvim only provides
-- `on_win`/`on_range`, so lines scrolled into its window never get parsed and
-- stay uncolored. Parse the visible ranges of Trouble buffers here so trouble's
-- existing highlighter can color them.
local M = {}

local ns = vim.api.nvim_create_namespace "config.trouble_treesitter"

function M.setup()
  if not vim.treesitter.highlighter._on_start then
    return
  end

  vim.api.nvim_set_decoration_provider(ns, {
    on_start = function()
      local cache = require("trouble.view.treesitter").cache
      local buf_ranges = {} ---@type table<number, table<number, number>[]>

      for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
        local buf = vim.api.nvim_win_get_buf(win)
        if cache[buf] then
          local topline = vim.fn.line("w0", win) - 1
          local botline = vim.fn.line("w$", win) + 1
          buf_ranges[buf] = buf_ranges[buf] or {}
          table.insert(buf_ranges[buf], { topline, botline })
        end
      end

      for buf, ranges in pairs(buf_ranges) do
        for _, hl in pairs(cache[buf]) do
          if hl.enabled and not hl.parsing then
            hl.parsing = nil
              == hl.parser:parse(ranges, function(_, trees)
                if hl.parsing then
                  hl.parsing = false
                  if trees and vim.api.nvim_buf_is_valid(buf) then
                    vim.api.nvim__redraw { buf = buf, valid = false, flush = false }
                  end
                end
              end)
          end
        end
      end
    end,
  })
end

return M
