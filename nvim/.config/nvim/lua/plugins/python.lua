-- Python: automatically activate a project-local `.venv`.
--
-- The lang.python extra already configures venv-selector, which caches the
-- last-used venv per workspace and re-activates it on later visits. This adds
-- the missing piece: the *first* time you open a Python file in a project, it
-- finds the nearest `.venv` (the layout uv and `python -m venv` produce) and
-- activates it -- so basedpyright/ruff resolve the right packages without ever
-- running `:VenvSelect`.
return {
  -- Match VSCode/Pylance default behavior: completion + hover, but no
  -- type-checking diagnostics. Pyright defaults to typeCheckingMode "standard",
  -- which surfaces errors (e.g. MappingProxyType not assignable to dict) that
  -- Pylance's default config never reported.
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        pyright = {
          settings = {
            python = {
              analysis = {
                typeCheckingMode = "off",
              },
            },
          },
        },
      },
    },
  },
  {
    "linux-cultist/venv-selector.nvim",
    init = function()
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "python",
      group = vim.api.nvim_create_augroup("venv_autoselect", { clear = true }),
      callback = function(args)
        local ok, vs = pcall(require, "venv-selector")
        if not ok then
          return
        end
        -- Walk up from the current file to find the nearest `.venv` directory.
        local file = vim.api.nvim_buf_get_name(args.buf)
        local from = file ~= "" and vim.fs.dirname(file) or (vim.uv or vim.loop).cwd()
        local hit = vim.fs.find(".venv", { upward = true, path = from, type = "directory" })[1]
        if not hit then
          return
        end
        local py = hit .. "/bin/python"
        -- Skip if no interpreter there, or this venv is already active
        -- (e.g. restored from cache or selected manually).
        if vim.fn.executable(py) == 0 or vs.python() == py then
          return
        end
        vs.activate_from_path(py)
      end,
    })
  end,
  },
}
