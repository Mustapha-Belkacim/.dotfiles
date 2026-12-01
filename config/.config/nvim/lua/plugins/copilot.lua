-- Keep Copilot away from LaTeX files, which may hold private information.
-- `optional` means this doesn't install Copilot; it only applies if something
-- else does (e.g. the ai.copilot extra), so the guardrail survives a reinstall.
return {
  {
    "zbirenbaum/copilot.lua",
    optional = true,
    opts = {
      filetypes = {
        tex = false,
        plaintex = false, -- some .tex files are detected as this
        bib = false,
      },
    },
  },
}
