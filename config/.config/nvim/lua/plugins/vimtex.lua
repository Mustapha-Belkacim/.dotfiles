-- Extend the "lervag/vimtex" spec from LazyVim's lang.tex extra.
-- VimTeX reads its g: options when it loads, so set them in `init`.
return {
  {
    "lervag/vimtex",
    init = function()
      -- Compiler: latexmk, with LuaLaTeX as the default engine
      vim.g.vimtex_compiler_latexmk_engines = { _ = "-lualatex" }

      -- Put all build output (PDF included) in <project>/auxiliary.
      -- A project's .latexmkrc can override this with its own $out_dir.
      vim.g.vimtex_compiler_latexmk = { out_dir = "auxiliary" }

      -- Viewer: Okular with SyncTeX forward search
      vim.g.vimtex_view_method = "general"
      vim.g.vimtex_view_general_viewer = "okular"
      vim.g.vimtex_view_general_options = "--unique file:@pdf\\#src:@line@tex"

      -- Open the quickfix window for errors only, not warnings
      vim.g.vimtex_quickfix_open_on_warning = 0

      -- Editing settings carried over from TeXstudio
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("tex_editing", { clear = true }),
        pattern = "tex",
        callback = function()
          -- Check spelling (VimTeX skips commands and math)
          vim.opt_local.spell = true
          vim.opt_local.spelllang = "en_us"
          -- Soft-wrap long lines at word boundaries
          vim.opt_local.wrap = true
          vim.opt_local.linebreak = true
          -- Indent with spaces
          vim.opt_local.expandtab = true
        end,
      })
    end,
  },
}
