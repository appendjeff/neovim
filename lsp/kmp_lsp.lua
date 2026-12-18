local root_markers = {
  ".git",
  "build.gradle",
  "build.gradle.kts",
  "settings.gradle",
  "settings.gradle.kts",
  "Package.swift",
}

return {
  cmd = { "kmp-lsp" },
  filetypes = { "kotlin", "java", "swift" },
  -- kmp-lsp can't analyze Gradle build scripts (.kts) and panics on them,
  -- which kills the client for every Kotlin buffer. Those go to kotlin_lsp.
  root_dir = function(bufnr, on_dir)
    if vim.api.nvim_buf_get_name(bufnr):match("%.kts$") then
      return
    end
    on_dir(vim.fs.root(bufnr, root_markers))
  end,
}
