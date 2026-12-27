-- Kotlin LSP via JetBrains' official kotlin-lsp CLI (installed with Homebrew:
-- `brew install JetBrains/utils/kotlin-lsp`). This disables the old, busted
-- Mason-managed kotlin_language_server and wires up kotlin_lsp instead.
-- See https://github.com/Kotlin/kotlin-lsp
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        kotlin_language_server = { enabled = false },
        kotlin_lsp = {
          cmd = { "kotlin-lsp", "--stdio" },
          filetypes = { "kotlin" },
          root_markers = {
            "settings.gradle",
            "settings.gradle.kts",
            "build.gradle",
            "build.gradle.kts",
            "pom.xml",
            ".git",
          },
          single_file_support = false,
        },
      },
      setup = {
        -- Tell LazyVim not to run the default setup for the old server.
        kotlin_language_server = function() return true end,
      },
    },
    -- LazyVim registers the kotlin_lsp server config (opts.servers above) but
    -- does NOT call vim.lsp.enable() for it -- kotlin_lsp is unknown to
    -- mason-lspconfig and falls through LazyVim's auto-enable path.
    --
    -- We must enable it ourselves, but it MUST be done once at startup -- NOT
    -- inside a FileType autocmd. vim.lsp.enable() installs its own FileType
    -- autocmd to auto-start clients, and only back-fills already-open buffers
    -- when vim.v.vim_did_enter == 1 (see runtime/lua/vim/lsp.lua). Calling it
    -- from within a FileType handler races that guard: during startup the
    -- handler fires before VimEnter, so the current buffer never starts and the
    -- just-registered autocmd is too late for this FileType cascade.
    --
    -- Registering the config + enabling here in init() runs before any Kotlin
    -- buffer's FileType fires, so the auto-start autocmd is in place in time and
    -- fires naturally for the first and all subsequent .kt buffers. We register
    -- the config defensively too, so enable does not depend on LazyVim's lazy
    -- load timing for lspconfig.
    init = function()
      vim.lsp.config("kotlin_lsp", {
        cmd = { "kotlin-lsp", "--stdio" },
        filetypes = { "kotlin" },
        root_markers = {
          "settings.gradle",
          "settings.gradle.kts",
          "build.gradle",
          "build.gradle.kts",
          "pom.xml",
          ".git",
        },
        single_file_support = false,
      })
      vim.lsp.enable("kotlin_lsp")
    end,
  },
}
