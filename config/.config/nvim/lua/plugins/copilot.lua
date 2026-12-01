-- Keep Copilot away from LaTeX files, which may hold private information.
return {
  {
    "zbirenbaum/copilot.lua",
    opts = {
      filetypes = {
        tex = false,
        plaintex = false, -- some .tex files are detected as this
        bib = false,
      },
    },
  },
}
