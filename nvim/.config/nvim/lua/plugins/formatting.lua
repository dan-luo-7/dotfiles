-- Formatting: extend LazyVim's built-in conform.nvim with Kotlin/Java
-- formatters (ported from previous config). LazyVim merges these into its
-- own formatters_by_ft, and handles format-on-save already.
return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        kotlin = { "ktlint" },
        java = { "google-java-format" },
      },
    },
  },
  -- Make sure Mason installs the formatter binaries.
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "ktlint", "google-java-format" } },
  },
}
