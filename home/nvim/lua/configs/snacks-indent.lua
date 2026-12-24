-- Hide the outermost indent guide drawn by snacks.indent.
-- snacks.indent does not expose an option to skip one indent level, so overlay
-- a blank cell over the leftmost column of indented lines.
local M = {}

local ns = vim.api.nvim_create_namespace "config.snacks_indent_hide_first"

function M.setup()
  vim.api.nvim_set_decoration_provider(ns, {
    on_win = function(_, win, buf, top, bottom)
      if vim.g.snacks_indent == false or vim.b[buf].snacks_indent == false then
        return false
      end
      if vim.bo[buf].buftype ~= "" then
        return false
      end
      local wininfo = vim.fn.getwininfo(win)[1]
      if not wininfo or wininfo.leftcol > 0 then
        return false
      end
      local sw = vim.bo[buf].shiftwidth
      if sw == 0 then
        sw = vim.bo[buf].tabstop
      end
      if sw == 0 or bottom < top then
        return false
      end
      local lines = vim.api.nvim_buf_get_lines(buf, top, bottom + 1, false)
      for i, line in ipairs(lines) do
        if line == "" or line:match "^%s" then
          vim.api.nvim_buf_set_extmark(buf, ns, top + i - 1, 0, {
            virt_text = { { " ", "SnacksIndentHidden" } },
            virt_text_pos = "overlay",
            virt_text_win_col = 0,
            hl_mode = "combine",
            priority = 300,
            ephemeral = true,
          })
        end
      end
      return false
    end,
  })
end

return M
