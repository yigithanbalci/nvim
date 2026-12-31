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
  table.insert(specs, {
    "snacks.nvim",
    keys = {
      { "<leader>fS", "", desc = "+snacks explorer" },
      {
        "<leader>fSc",
        function()
          Snacks.explorer({ cwd = vim.uv.cwd() })
        end,
        desc = "Snacks Explorer (cwd)",
      },
      {
        "<leader>fSf",
        function()
          Snacks.explorer({ cwd = vim.fn.expand("%:p:h") })
        end,
        desc = "Snacks Explorer (Directory of Current File)",
      },
      {
        "<leader>fSr",
        function()
          Snacks.explorer({ cwd = LazyVim.root() })
        end,
        desc = "Snacks Explorer (Root Dir)",
      },
    },
  })
end

return specs
