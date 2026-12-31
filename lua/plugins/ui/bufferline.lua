return {
  {
    "akinsho/bufferline.nvim",
    opts = {
      options = {
        -- Set these options to hide bufferline
        mode = "tabs", -- This disables tabline, you can also use "tabs" to show tab pages
        show_buffer_close_icons = false,
        show_close_icon = false,
      },
    },
    keys = {
      -- NOTE: the bar shows tabs (mode = "tabs" above), so LazyVim's bufferline keys would move between tabs
      -- here. These four bring back Vim's own H / L, and make [b / ]b move between buffers.
      --
      -- false doesn't work for H and L: it only removes bufferline's keys, then LazyVim's general keymaps
      -- map them to previous / next buffer. So they have to be mapped to something.
      --
      -- "H" is Vim's own H here, it doesn't call itself or another mapping, because remap is off by default
      -- in lazy.nvim keys. It was `normal! H` before, which does the same but drops counts: 5H (5th line of
      -- the window) went to the first line.
      --
      -- desc goes directly in the entry, not in its own { } like in vim.keymap.set, there it is ignored.
      { "<S-h>", "H", desc = "Make default H movement" },
      { "<S-l>", "L", desc = "Make default L movement" },
      { "[b", "<cmd>bprevious<cr>", desc = "Prev buffer (default no bufferline)" },
      { "]b", "<cmd>bnext<cr>", desc = "Next buffer (default no bufferline)" },
    },
  },
}
