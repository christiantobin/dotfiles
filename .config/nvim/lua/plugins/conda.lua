-- Only load when conda is installed; otherwise the plugin errors on every startup.
return {
  "kmontocam/nvim-conda",
  cond = vim.fn.executable("conda") == 1,
  cmd = { "CondaActivate", "CondaDeactivate" },
  dependencies = { "nvim-lua/plenary.nvim" },
}
