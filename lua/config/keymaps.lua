-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua

-- Find files in home directory
vim.keymap.set("n", "<leader>fh", function()
  Snacks.picker.files({
    cwd = vim.fn.expand("~"),
    cmd = "fd", -- pin the finder so the args below are valid
    args = { "--max-depth", "6" },
    exclude = { "Library", "node_modules", ".cache" },
  })
end, { desc = "Find files (home dir)" })

-- Reveal the current file in Finder
vim.keymap.set("n", "<leader>fO", function()
  vim.system({ "open", "-R", vim.fn.expand("%:p") })
end, { desc = "Reveal file in Finder" })

-- Copy the current file path to the clipboard
vim.keymap.set("n", "<leader>fy", function()
  local path = vim.fn.expand("%:p")
  vim.fn.setreg("+", path)
  vim.notify(path, vim.log.levels.INFO, { title = "Copied path" })
end, { desc = "Copy file path" })

-- Add any additional keymaps here
vim.keymap.set("n", "<leader>rr", ":terminal ./gradlew run<CR>", { desc = "Run project" })

-- Close the buffer on backspace
vim.keymap.set("n", "<leader><BS>", ":bd<CR>", { desc = "Close buffer" })

-- Run the python file
vim.keymap.set("n", "<leader>rp", function()
  vim.cmd("split | terminal python3 " .. vim.fn.expand("%"))
end, { desc = "Run python file" })

-- Fix the last misspelling with the first suggestion, keeping the cursor in place
vim.keymap.set("i", "<C-l>", "<c-g>u<Esc>[s1z=`]a<c-g>u", { desc = "Fix last misspelling" })

-- Fuzzy-pick spelling suggestions
vim.keymap.set("n", "z=", function()
  Snacks.picker.spelling()
end, { desc = "Spelling suggestions" })

-- Open Pull Request for LOC
vim.keymap.set("n", "<leader>gp", function()
  local file = vim.api.nvim_buf_get_name(0)
  local line = vim.api.nvim_win_get_cursor(0)[1]
  local blame = vim.fn.systemlist({ "git", "blame", "-L", line .. "," .. line, "--porcelain", file })
  local sha = blame[1] and blame[1]:match("^(%x+)")

  if not sha or sha:match("^0+$") then
    return vim.notify("Line is not committed yet", vim.log.levels.WARN)
  end

  -- Query GitHub API for associated PRs
  local cmd = string.format("gh api repos/{owner}/{repo}/commits/%s/pulls --jq '.[0].html_url'", sha)
  local pr_url = vim.fn.trim(vim.fn.system(cmd))

  if vim.v.shell_error == 0 and pr_url ~= "" and pr_url ~= "null" then
    vim.ui.open(pr_url)
  else
    vim.notify("No PR found for commit " .. sha:sub(1, 7) .. ". Opening commit instead.", vim.log.levels.INFO)
    Snacks.gitbrowse({ what = "commit", commit = sha })
  end
end, { desc = "GitHub Browse PR (LOC)" })
