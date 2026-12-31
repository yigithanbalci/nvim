if not _G.yeet.plugins.ai.claude_code.enabled then
  return {}
end

-- Shows the running Claude session in a float. The plugin fixes the window position when Claude starts,
-- so this moves the same buffer between the side panel and a float instead of starting a second session.
local float = { win = nil, fullscreen = false }

local function float_config(fullscreen)
  local columns, lines = vim.o.columns, vim.o.lines - vim.o.cmdheight
  local width = fullscreen and columns or math.floor(columns * 0.85)
  local height = fullscreen and lines or math.floor(lines * 0.85)
  return {
    relative = "editor",
    width = width,
    height = height,
    col = math.floor((columns - width) / 2),
    row = math.floor((lines - height) / 2),
    border = fullscreen and "none" or "rounded",
  }
end

---@return boolean closed whether a float was open
local function close_float()
  local win = float.win
  float.win = nil
  if win and vim.api.nvim_win_is_valid(win) then
    vim.api.nvim_win_close(win, false)
    return true
  end
  return false
end

local function toggle_float(fullscreen)
  if float.win and vim.api.nvim_win_is_valid(float.win) then
    if float.fullscreen == fullscreen then
      close_float()
      return
    end
    -- Switch between popup and fullscreen
    float.fullscreen = fullscreen
    vim.api.nvim_win_set_config(float.win, float_config(fullscreen))
    vim.api.nvim_set_current_win(float.win)
    vim.cmd.startinsert()
    return
  end

  local terminal = require("claudecode.terminal")
  local buf = terminal.get_active_terminal_bufnr()
  if not buf then
    terminal.open()
    buf = terminal.get_active_terminal_bufnr()
  end
  if not buf then
    return
  end

  local panels = vim.fn.win_findbuf(buf)
  float.fullscreen = fullscreen
  float.win = vim.api.nvim_open_win(buf, true, vim.tbl_extend("force", float_config(fullscreen), { style = "minimal" }))
  -- Close the side panel so the terminal takes the size of the float
  for _, win in ipairs(panels) do
    pcall(vim.api.nvim_win_close, win, false)
  end
  vim.api.nvim_set_current_win(float.win)
  vim.cmd.startinsert()
end

return {
  {
    "coder/claudecode.nvim",
    opts = {
      diff_opts = {
        open_in_new_tab = true,
        hide_terminal_in_new_tab = true,
      },
    },
    init = function()
      -- When a diff opens in a new tab, toggle the claudecode terminal in the original tab
      -- so toggling it back is a single press instead of two.
      vim.api.nvim_create_autocmd("TabNewEntered", {
        callback = function()
          vim.schedule(function()
            local buf = vim.api.nvim_get_current_buf()
            if vim.b[buf].claudecode_diff_tab_name and not close_float() then
              local ok, terminal = pcall(require, "claudecode.terminal")
              if ok then
                terminal.toggle()
              end
            end
          end)
        end,
      })
      vim.api.nvim_create_autocmd("VimResized", {
        callback = function()
          if float.win and vim.api.nvim_win_is_valid(float.win) then
            vim.api.nvim_win_set_config(float.win, float_config(float.fullscreen))
          end
        end,
      })
    end,
    keys = {
      -- Nullify LazyVim claudecode extra defaults to avoid conflicts
      -- NOTE: false only disables the given mode (normal by default) and ft
      { "<leader>af", false },
      { "<leader>ar", false },
      { "<leader>aC", false },
      { "<leader>ab", false },
      { "<leader>as", false, mode = "v" },
      { "<leader>as", false, ft = { "NvimTree", "neo-tree", "oil" } },
      -- NOTE: more convenient and I use that
      -- { "<leader>aa", false },
      { "<leader>ad", false },
      -- Custom keybindings
      { "<leader>a", "", desc = "+ai", mode = { "n", "v" } },
      {
        "<leader>ac",
        function()
          if not close_float() then
            vim.cmd.ClaudeCode()
          end
        end,
        desc = "Toggle Claude",
      },
      { "<leader>aC", "", desc = "+ClaudeCode", mode = { "n", "v" } },
      { "<leader>aCf", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus Claude" },
      {
        "<leader>aCp",
        function()
          toggle_float(false)
        end,
        desc = "Toggle Claude popup",
      },
      {
        "<leader>aCF",
        function()
          toggle_float(true)
        end,
        desc = "Toggle Claude fullscreen",
      },
      { "<leader>aCr", "<cmd>ClaudeCode --resume<cr>", desc = "Resume Claude" },
      { "<leader>aCC", "<cmd>ClaudeCode --continue<cr>", desc = "Continue Claude" },
      { "<leader>aCb", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add current buffer" },
      { "<leader>aCs", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send to Claude" },
      {
        "<leader>aCs",
        "<cmd>ClaudeCodeTreeAdd<cr>",
        desc = "Add file",
        ft = { "NvimTree", "neo-tree", "oil" },
      },
      -- Diff management
      { "<leader>aCa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept diff" },
      { "<leader>aCd", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Deny diff" },
    },
  },
}
