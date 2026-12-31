if _G.yeet.search ~= "snacks" then
  return {}
end

-- Shows the toggle keys on the bottom border of the search box
local function key_hints(layout)
  local function add(box)
    if box.box == "vertical" and box.title then
      box.footer = " M-h dotfiles | M-i ignored | F1 all keys "
      box.footer_pos = "center"
    end
    for _, child in ipairs(box) do
      add(child)
    end
  end
  add(layout.layout)
end

return {
  {
    "snacks.nvim",
    opts = {
      picker = {
        sources = {
          files = { hidden = true, layout = { config = key_hints } }, -- Find dotfiles like .gitignore
          grep = { layout = { config = key_hints } },
        },
        win = {
          input = {
            keys = {
              ["<F1>"] = { "toggle_help_input", mode = { "n", "i" } },
              ["g?"] = "toggle_help_input",
            },
          },
          list = { keys = { ["<F1>"] = "toggle_help_list", ["g?"] = "toggle_help_list" } },
        },
      },
    },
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
