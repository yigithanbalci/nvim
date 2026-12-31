if not _G.yeet.plugins.editor.snacks_explorer.enabled then
  return {}
end
-- Snacks file explorer
-- NOTE: it is part of snacks.nvim, so it works without LazyVim's snacks_explorer extra. LazyVim only
-- enables that extra when its own explorer is snacks (vim.g.lazyvim_explorer in config/options.lua)
return {
  {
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
  },
}
