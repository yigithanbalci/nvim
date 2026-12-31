if not _G.yeet.plugins.langs.java.enabled then
  return {}
end
-- This is the same as in lspconfig.configs.jdtls, but avoids
-- needing to require that when this module loads.
local java_filetypes = { "java" }

-- Whether the buffer is a Spring Boot config file (application*.yml, bootstrap*.properties etc.) with a
-- build file that mentions Spring Boot in its folder or above it
local function is_spring_config(buf)
  local path = vim.api.nvim_buf_get_name(buf)
  local name = vim.fs.basename(path)
  if not (name:find("^application") or name:find("^bootstrap")) then
    return false
  end
  local build_files = vim.fs.find(
    { "pom.xml", "build.gradle", "build.gradle.kts" },
    { path = vim.fs.dirname(path), upward = true, type = "file", limit = math.huge }
  )
  for _, build_file in ipairs(build_files) do
    local text = table.concat(vim.fn.readfile(build_file), "\n")
    -- org.springframework.boot, spring-boot-starter-*, libs.plugins.spring.boot (Gradle version catalog)
    if text:find("springframework%.boot") or text:find("spring[-.]boot") then
      return true
    end
  end
  return false
end

return {
  {
    "mfussenegger/nvim-jdtls",
    dependencies = { "folke/which-key.nvim" },
    ft = java_filetypes,
    opts = {
      settings = {
        java = {
          inlayHints = { parameterNames = { enabled = "all" } },
          configuration = {
            updateBuildConfiguration = "automatic",
            runtimes = {},
          },
          compile = {
            annotationProcessing = { enabled = true },
          },
        },
      },
    },
  },
  -- Using autocmd launch (default)
  -- Default uses jars from mason or ~/.vscode/extensions/vmware.vscode-spring-boot-x.x.x
  {
    "JavaHello/spring-boot.nvim",
    ft = java_filetypes,
    -- NOTE: yaml and jproperties are not in ft, because loading this plugin also starts jdtls, so opening any
    -- yaml file (GitHub workflow, Docker Compose etc.) started Java. Load it only for Spring Boot config files.
    --
    -- Limits, in these cases Spring support does not start by itself for a config file:
    --   - It has no build file in its folder or above, e.g. in a separate config repository.
    --   - Its name does not start with application or bootstrap, e.g. set with spring.config.name. The Spring
    --     language server ignores those too, so this one can't be solved here.
    --   - The build files above it don't mention Spring Boot, e.g. it comes from a convention plugin or from a
    --     parent pom outside the project. See is_spring_config above to match more names.
    -- For the first and the last, open any .java file or run `:Lazy load spring-boot.nvim`. Config files that
    -- are already open are picked up as well.
    init = function()
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("spring_boot_config", { clear = true }),
        pattern = { "yaml", "jproperties" },
        callback = function(ev)
          if not package.loaded["spring_boot"] and is_spring_config(ev.buf) then
            require("lazy").load({ plugins = { "spring-boot.nvim" } })
          end
        end,
      })
    end,
    dependencies = {
      "mfussenegger/nvim-jdtls", -- or nvim-java, nvim-lspconfig
      -- NOTE: spring-boot.nvim only needs a picker for vim.ui.select (e.g. symbol picking), which
      -- snacks handles now. Uncomment when _G.yeet.search in config/options.lua is "fzf-lua" again.
      -- "ibhagwan/fzf-lua", -- optional, for UI features like symbol picking. Other pickers (e.g., telescope.nvim) can also be used.
    },
    opts = {},
  },
}
