local function augroup(name)
  return vim.api.nvim_create_augroup(name, { clear = true })
end

vim.api.nvim_create_autocmd("FileType", {
  group = augroup("close_with_q"),
  pattern = {
    -- "help",
    "PlenaryTestPopup",
    "checkhealth",
    "dbout",
    "gitsigns-blame",
    "grug-far",
    "help",
    "neotest-output",
    "neotest-output-panel",
    "neotest-summary",
    "notify",
    "snacks_win",
    "spectre_panel",
    "startuptime",
    "tsplayground",
    "lspinfo",
    "man",
    "qf",
  },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = event.buf, silent = true })
  end,
})

vim.api.nvim_create_autocmd("TextYankPost", {
  group = augroup("highlight_yank"),
  callback = function()
    vim.highlight.on_yank()
  end,
})

--[[
vim.api.nvim_create_autocmd({ "VimResized" }, {
  group = augroup("resize_splits"),
  callback = function()
    vim.cmd("tabdo wincmd =")
  end,
})
]]

-- Auto create dir when saving a file, in case some intermediate directory does not exist
vim.api.nvim_create_autocmd({ "BufWritePre" }, {
  group = augroup("auto_create_dir"),
  callback = function(event)
    if event.match:match("^%w%w+://") then
      return
    end
    local file = vim.uv.fs_realpath(event.match) or event.match
    vim.fn.mkdir(vim.fn.fnamemodify(file, ":p:h"), "p")
  end,
})

-- Automatically save session to Neovim's state directory
vim.api.nvim_create_autocmd("VimLeavePre", {
  callback = function()
    --[[ if vim.fn.exists(":Neotree") == 2 then
      vim.cmd("Neotree close")
    end ]]
    if vim.v.this_session == "" then
      local buf = vim.api.nvim_get_current_buf()
      local file = vim.api.nvim_buf_get_name(buf)
      if vim.bo[buf].buftype ~= "" or file == "" then
        return
      end
      local root = vim.fs.root(buf, ".git") or vim.fs.dirname(file)
      root = vim.uv.fs_realpath(root) or root
      local dir = vim.fn.stdpath("state") .. "/sessions"
      vim.fn.mkdir(dir, "p")
      local label = vim.fs.basename(root):gsub("[^%w_.-]", "_")
      local name = ("auto-%s-%s.vim"):format(label, vim.fn.sha256(root):sub(1, 16))
      vim.cmd("mksession! " .. vim.fn.fnameescape(dir .. "/" .. name))
    end
  end,
  desc = "Save a project snapshot when no explicit session is active",
})
-- go to last loc when opening a buffer
vim.api.nvim_create_autocmd("BufReadPost", {
  group = augroup("last_loc"),
  callback = function()
    local exclude = { "gitcommit" }
    local buf = vim.api.nvim_get_current_buf()
    if vim.tbl_contains(exclude, vim.bo[buf].filetype) then
      return
    end
    local mark = vim.api.nvim_buf_get_mark(buf, '"')
    local lcount = vim.api.nvim_buf_line_count(buf)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

vim.api.nvim_create_autocmd("LspProgress", {
  callback = function(ev)
    local spinner = { "⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏" }
    vim.notify(vim.lsp.status(), "info", {
      id = "lsp_progress",
      title = "LSP Progress",
      opts = function(notif)
        notif.icon = ev.data.params.value.kind == "end" and " "
          or spinner[math.floor(vim.uv.hrtime() / (1e6 * 80)) % #spinner + 1]
      end,
    })
  end,
})

vim.api.nvim_create_autocmd("InsertEnter", {
  group = augroup("enable_copilot"),
  once = true,
  callback = function()
    -- vim.diagnostic.config({ virtual_text = false })
    vim.lsp.enable("copilot")
    -- vim.lsp.enable("copilot_ls")
  end,
})

--[[ vim.api.nvim_create_autocmd("BufEnter", {
  callback = function()
    vim.diagnostic.config({ virtual_text = false })
  end,
}) ]]
