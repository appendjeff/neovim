return {
  {
    "neovim/nvim-lspconfig",
    init = function()
      vim.lsp.enable("kmp_lsp")
    end,
    opts = {
      servers = {
        kotlin_language_server = { enabled = false },
        -- JetBrains kotlin-lsp, only for Gradle build scripts (.kts); kmp_lsp handles .kt.
        -- Rooted at the nearest settings.gradle* so one server serves the whole Gradle build.
        kotlin_lsp = {
          root_dir = function(bufnr, on_dir)
            if vim.api.nvim_buf_get_name(bufnr):match("%.kts$") then
              on_dir(vim.fs.root(bufnr, { "settings.gradle.kts", "settings.gradle" }))
            end
          end,
        },
        ["*"] = {
          keys = {
            -- Open picker immediately instead of waiting up to 5s for results
            { "gr", function() Snacks.picker.lsp_references({ show_delay = 0 }) end, nowait = true, desc = "References" },
          },
        },
      },
    },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, { "kotlin" })
    end,
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters = {
        ktfmt = {
          command = "java",
          args = { "-jar", vim.fn.expand("~/bin/ktfmt-0-55.jar"), "--meta-style", "-" },
          stdin = true,
        },
      },
      formatters_by_ft = {
        kotlin = { "ktfmt" },
      },
    },
    init = function()
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "kotlin",
        callback = function()
          vim.b.autoformat = true
        end,
      })
    end,
  },
}
