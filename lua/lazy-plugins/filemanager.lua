return {
  { -- "mikavilpas/yazi.nvim",
    "mikavilpas/yazi.nvim",
    keys = {
      { "<leader>R", "<cmd>Yazi<cr>", desc = "Open yazi at the current file" },
      -- { "<leader>r", "<cmd>Yazi cwd<cr>", desc = "Open the file manager in nvim's working directory", },
      { "<leader>r", "<cmd>Yazi toggle<cr>", desc = "Resume the last yazi session" },
    },
    opts = {
      -- if you want to open yazi instead of netrw, see below for more info
      open_for_directories = false,
      keymaps = {
        show_help = "<f1>",
        open_file_in_vertical_split = "<c-v>",
        open_file_in_horizontal_split = "<c-s>",
        open_file_in_tab = "<c-t>",
        change_working_directory = "<c-.>",
        -- grep_in_directory = '<c-s>',
        -- replace_in_directory = '<c-g>',
        cycle_open_buffers = "<tab>",
        -- copy_relative_path_to_selected_files = '<c-y>',
        send_to_quickfix_list = "<c-q>",
      },
    },
  },
  {
    "987poiuytrewq/direct.nvim",
    enabled = false,
    version = "*",
    opts = {
      map_default_keys = true, -- install the default keyboard mappings
      map_mouse_keys = false, -- opt in to mouse-click mappings
      mappings = {}, -- action = key, action = false, or key = function(entry)
      sort = "name", -- 'name', 'natural' or a comparator function
      sort_directories_first = true, -- list directories before files
      show_hidden = true, -- show dotfiles (toggle with `gh`)
      respect_gitignore = true, -- hide Git-ignored entries (toggle with `gi`)
      collapse_single_entry_directories = true, -- show `a/b/c/` chains as one row (toggle with `gC`)
      undo_confirm = "elsewhere", -- true, false, or 'elsewhere': confirm outside this listing
      buffers = {
        reuse = true, -- reuse an existing listing for the same directory
        open_in = "current", -- or 'new' to keep the listing when opening a file
      },
    },
  },
  { -- "echasnovski/mini.files",
    "echasnovski/mini.files",
    -- version = false,
    -- enabled = false,
    keys = {
      { "<leader>E", ":lua MiniFiles.open()<cr>", desc = "mini file " },
    },
    opts = {
      mappings = {
        close = "q",
        go_in = "l",
        go_in_plus = "",
        go_out = "h",
        go_out_plus = "",
        reset = "<BS>",
        show_help = "?",
        synchronize = "=",
        trim_left = "<",
        trim_right = ">",
      },
      options = {
        use_as_default_explorer = false,
      },
      windows = {
        preview = true,
        width_focus = 50,
        width_nofocus = 25, -- Width of non-focused window
        width_preview = 45, -- Width of preview window
      },
    },
  },
  -- disabled
  { -- 'stevearc/oil.nvim',
    "stevearc/oil.nvim",
    enabled = false,
    cmd = "Oil",
    opts = {},
    dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if prefer nvim-web-devicons
  },
}
