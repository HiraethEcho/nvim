-- Biome selects buffers using the filetypes and root markers in lsp/biome.lua.
vim.lsp.enable("biome")

-- vim.lsp.enable("copilot") -- from nvim-lspconfig with LspCopilotSignIn. required by single fang2hou/blink-copilot
-- vim.lsp.enable("copilot_ls") -- by copilotlsp-nvim/copilot-lsp

vim.keymap.set("n", "<leader>ll", ":lsp enable ", { desc = "Enable LSP by name" })
vim.keymap.set("n", "<leader>ls", "<cmd>lsp stop<cr>", { silent = true, desc = "Stop LSP for current buffer" })
vim.keymap.set("v", "<leader>F", vim.lsp.buf.format, { silent = true, desc = "LSP format range" })
