if _G.yeet.search ~= "snacks" then
  return {}
end
return {
  {
    "snacks.nvim",
    keys = {
      -- Most recently used first. The current buffer is left out, so <CR> goes to the previous one
      {
        "<leader><space>",
        function()
          Snacks.picker.buffers({ current = false })
        end,
        desc = "Buffers",
      },
      -- NOTE: fzf-lua had Commits on both <leader>gc and <leader>gl, snacks only has <leader>gl
      -- { "<leader>gc", function() Snacks.picker.git_log({ cwd = LazyVim.root.git() }) end, desc = "Git Log" },
      { "<leader>gd", false }, -- Disable LazyVim's snacks picker Git Diff so diffview.nvim owns <leader>gd
      { "<leader>gD", false }, -- Disable LazyVim's snacks picker Git Diff so diffview.nvim owns <leader>gD
    },
  },
}
