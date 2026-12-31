-- LazyVim loads its own options before this file, so only list what differs:
-- https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua

local opt = vim.opt

-- NOTE: do not sync with system clipboard
opt.clipboard = ""
opt.completeopt = "menuone,noinsert,noselect"
opt.guicursor = "" -- make cursor block in insert mode

-- My configs table that will be used a lot of places
_G.yeet = _G.yeet or {}
_G.yeet.search = "fzf-lua" -- "fzf-lua" | "snacks" | "telescope"

-- Tell LazyVim which picker and explorer to set up, based on my own config. Otherwise it
-- decides from install_version in lazyvim.json. LazyVim only knows neo-tree and snacks as
-- explorers, what <leader>e opens is still decided by editor.file_explorer in plugins/config.lua
vim.g.lazyvim_picker = _G.yeet.search == "fzf-lua" and "fzf" or _G.yeet.search
vim.g.lazyvim_explorer = _G.yeet.plugins.editor.neo_tree.enabled and "neo-tree" or "snacks"

-- Pin Node.js to nvm default so all plugins/LSPs use an LTS version,
-- regardless of any `nvm use` done in the shell before launching nvim.
local nvm_dir = vim.env.NVM_DIR or (vim.env.HOME .. "/.nvm")
local ok, lines = pcall(vim.fn.readfile, nvm_dir .. "/alias/default")
if ok and #lines > 0 then
  local major = lines[1]:match("^(%d+)")
  if major then
    local matches = vim.fn.glob(nvm_dir .. "/versions/node/v" .. major .. ".*/bin", true, true)
    if #matches > 0 then
      vim.env.PATH = matches[#matches] .. ":" .. vim.env.PATH
    end
  end
end
