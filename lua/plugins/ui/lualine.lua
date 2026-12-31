-- Adjusts LazyVim's lualine instead of replacing it, so components added by
-- LazyVim and its extras (Copilot/Sidekick status, Trouble symbols, ...) are kept.

-- Remove a component by name and return it, so it can be moved to another section
local function take(section, name)
  for i, component in ipairs(section) do
    if component[1] == name then
      return table.remove(section, i)
    end
  end
end

return {
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      local s = opts.sections

      -- git diff next to the branch
      table.insert(s.lualine_b, take(s.lualine_x, "diff"))

      -- only errors and warnings, on the right
      local diagnostics = take(s.lualine_c, "diagnostics")
      if diagnostics then
        diagnostics.sections = { "error", "warn" }
        table.insert(s.lualine_x, diagnostics)
      end

      -- plain filename instead of LazyVim's pretty_path, which follows the filetype icon
      for i, component in ipairs(s.lualine_c) do
        if component[1] == "filetype" then
          component.separator = nil
          component.padding = { left = 1, right = 1 }
          s.lualine_c[i + 1] = {
            "filename",
            newfile_status = true,
            path = 0,
            symbols = { modified = "[+]", readonly = "[-]", unnamed = "[No Name]", newfile = "[New]" },
          }
          break
        end
      end

      -- LSP clients instead of the clock, which is already on the OS and tmux bars
      s.lualine_z = {
        {
          function()
            local names = vim.tbl_map(function(client)
              return (client.name:gsub("%.nvim$", ""))
            end, vim.lsp.get_clients({ bufnr = 0 }))
            return " " .. table.concat(names, ", ")
          end,
          cond = function()
            return #vim.lsp.get_clients({ bufnr = 0 }) > 0
          end,
        },
      }
    end,
  },
}
