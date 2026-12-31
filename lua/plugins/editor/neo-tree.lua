if not _G.yeet.plugins.editor.neo_tree.enabled then
  return {}
end
-- Neotree file manager
-- NOTE: LazyVim's neo-tree extra does the base setup, this file only adds custom overrides
-- Used by the <leader>fn keys below, and by <leader>e / <leader>E when it is the chosen file_explorer
local explorer = {
  cwd = function()
    require("neo-tree.command").execute({ toggle = true, dir = vim.uv.cwd() })
  end,
  file = function()
    require("neo-tree.command").execute({ toggle = true, dir = vim.fn.expand("%:p:h") })
  end,
  root = function()
    require("neo-tree.command").execute({ toggle = true, dir = LazyVim.root() })
  end,
}
_G.yeet.explorers["neo-tree"] = explorer

return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    keys = {
      -- NOTE: drop the explorer keys of LazyVim's neo-tree extra. lazy.nvim sets a plugin's keys again when
      -- it loads, so after e.g. <leader>ge these would replace mine from config/keymaps.lua, and <leader>e
      -- would open neo-tree instead of editor.file_explorer until restart.
      { "<leader>fe", false },
      { "<leader>fE", false },
      { "<leader>e", false },
      { "<leader>E", false },
      -- NOTE: keep this group entry, it stops LazyVim from mapping <leader>fn to "New File".
      -- New File is on <leader>fN instead, details at the end of config/keymaps.lua
      { "<leader>fn", "", desc = "+neo-tree" },
      { "<leader>fnc", explorer.cwd, desc = "NeoTree (cwd)" },
      { "<leader>fnf", explorer.file, desc = "NeoTree (Directory of Current File)" },
      { "<leader>fnr", explorer.root, desc = "NeoTree (Root Dir)" },
      {
        "<leader>ge",
        function()
          require("neo-tree.command").execute({ source = "git_status", toggle = true })
        end,
        desc = "Git Explorer",
      },
      {
        "<leader>be",
        function()
          require("neo-tree.command").execute({ source = "buffers", toggle = true })
        end,
        desc = "Buffer Explorer",
      },
    },
    opts = {
      window = {
        --NOTE: position: left, right, top, bottom, float, current
        --current Open within the current window, like netrw or vinegar would.
        --left breaks other buffers, so, I made it float instead
        position = "float",
        mappings = {
          ["l"] = { "open", nowait = true },
          ["L"] = "focus_preview",
          ["h"] = "close_node",
        },
      },
      open_files_do_not_replace_types = { "terminal", "Trouble", "trouble", "qf", "Outline", "neo-tree" },
      event_handlers = {
        {
          event = "file_opened",
          handler = function()
            require("neo-tree.command").execute({ action = "focus" })
          end,
        },
      },
      filesystem = {
        filtered_items = {
          visible = true,
          hide_dotfiles = false,
          hide_gitignored = true,
          hide_by_name = {
            ".git",
          },
          never_show = {},
        },
      },
    },
  },
}
