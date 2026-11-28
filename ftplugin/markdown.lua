vim.lsp.enable("marksman")
-- vim.lsp.enable("harper_ls")

local forms = {
  { "", "" },
  { "$", "$" },
  { [[\(]], [[\)]] },
  { "$$", "$$" },
  { [[\[]], "\\]" },
}

local function cycle_math_selection()
  local mode = vim.fn.mode()
  if mode ~= "v" and mode ~= "V" then
    return
  end
  -- The Visual anchor and cursor describe the selection while it is active.
  local first, last = vim.fn.getpos("v"), vim.fn.getpos(".")
  local opts = { type = mode }
  local region = vim.fn.getregionpos(first, last, opts)
  local selected_lines = vim.fn.getregion(first, last, opts)
  local start = region[1][1]
  local start_row, start_col = start[2] - 1, start[3] - 1
  local end_row = region[#region][2][2] - 1
  local end_col = #selected_lines[#selected_lines]
  if start_row == end_row then
    end_col = end_col + start_col
  end
  local selected = table.concat(selected_lines, "\n")

  local form_index, body = 1, selected
  -- Longest delimiters first, so $$...$$ is not read as $...$.
  for _, i in ipairs({ 4, 5, 3, 2 }) do
    local left, right = unpack(forms[i])
    if #selected >= #left + #right and selected:sub(1, #left) == left and selected:sub(-#right) == right then
      form_index = i
      body = selected:sub(#left + 1, #selected - #right)
      break
    end
  end

  local next_form = forms[form_index % #forms + 1]
  local replacement = next_form[1] .. body .. next_form[2]
  local replacement_lines = vim.split(replacement, "\n", { plain = true })

  vim.cmd.normal({ args = { "\27" }, bang = true })
  vim.api.nvim_buf_set_text(0, start_row, start_col, end_row, end_col, replacement_lines)

  local final_row = start_row + #replacement_lines - 1
  local final_line = replacement_lines[#replacement_lines]
  local final_col = #final_line
  if mode == "v" and vim.o.selection ~= "exclusive" and final_col > 0 then
    final_col = vim.fn.byteidx(final_line, vim.fn.strchars(final_line, true) - 1)
  end
  if final_row == start_row then
    final_col = final_col + start_col
  end

  vim.api.nvim_win_set_cursor(0, { start_row + 1, start_col })
  vim.cmd.normal({ args = { mode }, bang = true })
  vim.api.nvim_win_set_cursor(0, { final_row + 1, final_col })
end

-- vim.keymap.set("x", "<C-m>", cycle_math_selection, { buffer = true, desc = "Cycle Markdown math delimiters" })
