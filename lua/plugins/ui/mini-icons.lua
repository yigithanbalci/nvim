-- File icons, used by oil, neo-tree, mini.files, the picker etc.
-- NOTE: only the ones that differ from what is enabled now. LazyVim's language extras add their own,
-- e.g. tsconfig.json, yarn.lock and eslint.config.js come from its TypeScript extra.
return {
  {
    "nvim-mini/mini.icons",
    opts = {
      file = {
        ["package.json"] = { glyph = "", hl = "MiniIconsYellow" }, -- LazyVim's TypeScript extra has it green
        -- Same as LazyVim's Go extra, here because langs.go is disabled in plugins/config.lua
        [".go-version"] = { glyph = "", hl = "MiniIconsBlue" },
      },
      -- Go templates: by extension for *.gotmpl files, because Neovim doesn't detect their filetype here,
      -- and by filetype for buffers that have it set
      extension = {
        gotmpl = { glyph = "󰟓", hl = "MiniIconsGrey" },
      },
      filetype = {
        gotmpl = { glyph = "󰟓", hl = "MiniIconsGrey" },
      },
    },
  },
}
