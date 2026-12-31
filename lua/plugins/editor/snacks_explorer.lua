-- Snacks file explorer
-- NOTE: it is part of snacks.nvim, so it works without LazyVim's snacks_explorer extra. LazyVim only
-- enables that extra when its own explorer is snacks (vim.g.lazyvim_explorer in config/options.lua)
local specs = {
  {
    "snacks.nvim",
    keys = {
      -- NOTE: drop the explorer keys of LazyVim's snacks_explorer extra, like in neo-tree.lua. Mine from
      -- config/keymaps.lua already win because snacks loads at startup, this is only a safeguard. It is
      -- outside the enabled check because LazyVim's extra does not depend on that flag.
      { "<leader>fe", false },
      { "<leader>fE", false },
      { "<leader>e", false },
      { "<leader>E", false },
    },
  },
}

if _G.yeet.plugins.editor.snacks_explorer.enabled then
  -- Used by the <leader>fS keys below, and by <leader>e / <leader>E when it is the chosen file_explorer
  local explorer = {
    cwd = function()
      Snacks.explorer({ cwd = vim.uv.cwd() })
    end,
    file = function()
      Snacks.explorer({ cwd = vim.fn.expand("%:p:h") })
    end,
    root = function()
      Snacks.explorer({ cwd = LazyVim.root() })
    end,
  }
  _G.yeet.explorers.snacks = explorer

  table.insert(specs, {
    "snacks.nvim",
    keys = {
      { "<leader>fS", "", desc = "+snacks explorer" },
      { "<leader>fSc", explorer.cwd, desc = "Snacks Explorer (cwd)" },
      { "<leader>fSf", explorer.file, desc = "Snacks Explorer (Directory of Current File)" },
      { "<leader>fSr", explorer.root, desc = "Snacks Explorer (Root Dir)" },
    },
  })
end

return specs
