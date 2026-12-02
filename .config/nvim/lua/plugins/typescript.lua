-- TypeScript uses LazyVim's vtsls (lang.typescript extra). This restores the
-- "remove unused imports" key from the old typescript-tools setup; organize imports
-- (<leader>co) and fix all (<leader>cD) come with the extra. Appended rather than
-- set as a table, which would replace the extra's own key list.
return {
  "neovim/nvim-lspconfig",
  opts = function(_, opts)
    local vtsls = opts.servers.vtsls or {}
    opts.servers.vtsls = vtsls
    vtsls.keys = vtsls.keys or {}
    table.insert(vtsls.keys, {
      "<leader>cu",
      LazyVim.lsp.action["source.removeUnusedImports.ts"],
      desc = "Remove unused imports",
    })
  end,
}
