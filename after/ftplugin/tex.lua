local undo = {}
local function map(lhs, rhs, desc)
  vim.keymap.set("n", lhs, rhs, { buffer = true, silent = true, desc = desc })
  undo[#undo + 1] = "silent! nunmap <buffer> " .. lhs
end

map("<CR>", "<cmd>TexlabForward<CR>", "Texlab forward search")
map("<CR><CR>", "<cmd>TexlabBuild<CR>", "Texlab build")
map("<localleader>m", "<Plug>(vimtex-env-toggle-math)", "Toggle math environment")
map("<localleader>e", "<Plug>(vimtex-toc-toggle)", "Toggle table of contents")
map("<localleader>v", "<Plug>(vimtex-view)", "View PDF")
map("<localleader>i", "<Plug>(vimtex-imaps-list)", "List insert mappings")
map("<localleader>a", "<Plug>(vimtex-context-menu)", "Open context menu")
map("<localleader>s", "<Plug>(vimtex-env-toggle-star)", "Toggle starred environment")

if vim.b.undo_ftplugin and vim.b.undo_ftplugin ~= "" then
  table.insert(undo, 1, vim.b.undo_ftplugin)
end
vim.b.undo_ftplugin = table.concat(undo, "|")
