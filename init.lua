-- `PROF=1 nvim` to start nvim with profiler
if vim.env.PROF == "1" then
  local snacks = vim.fn.stdpath("data") .. "/lazy/snacks.nvim"
  vim.opt.rtp:append(snacks)
  require("snacks.profiler").startup({
    -- LuaSnip decorators use the original function as their registry key.
    filter_mod = { ["^luasnip"] = false },
    startup = {
      -- event = "VimEnter", -- stop profiler on this event. Defaults to `VimEnter`
      -- event = "UIEnter",
      event = "VeryLazy",
    },
  })
end

-- vim.g.mapleader = " "
-- vim.g.maplocalleader = ","

vim.g.mapleader = vim.keycode("<space>")
vim.g.maplocalleader = vim.keycode(",")

require("options")
require("keymaps")
vim.cmd.colorscheme("paper")
require("pm")
