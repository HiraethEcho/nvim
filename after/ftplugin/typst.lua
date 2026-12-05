vim.keymap.set("n", "<CR><CR>", "<cmd>TypstPreview<CR>", { buffer = true, silent = true, desc = "Typst Preview" })
vim.keymap.set("n", "<CR>", "<cmd>TypstPreviewSyncCursor<CR>", { buffer = true, silent = true, desc = "Typst Sync Cursor" })

local undo = "silent! nunmap <buffer> <CR><CR>|silent! nunmap <buffer> <CR>"
vim.b.undo_ftplugin = vim.b.undo_ftplugin and (vim.b.undo_ftplugin .. "|" .. undo) or undo
