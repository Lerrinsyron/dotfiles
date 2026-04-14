require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- moving lines
map("n", "<A-j>", ":m .+1<CR>==", { desc = "Move line down" })
map("n", "<A-k>", ":m .-2<CR>==", { desc = "Move line up" })
map("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move block down" })
map("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move block up" })

-- terminal configs
local term_buf = nil
local term_win = nil

map("n", "<A-h>", function()
  -- if window exists and is valid → close it
  if term_win and vim.api.nvim_win_is_valid(term_win) then
    vim.api.nvim_win_hide(term_win)
    return
  end

  -- if buffer exists but window is gone → reuse it
  if term_buf and vim.api.nvim_buf_is_valid(term_buf) then
    vim.cmd "botright 10split"
    vim.api.nvim_win_set_buf(0, term_buf)
    term_win = vim.api.nvim_get_current_win()
    return
  end

  -- create new terminal
  vim.cmd "botright 10split | terminal"
  term_buf = vim.api.nvim_get_current_buf()
  term_win = vim.api.nvim_get_current_win()
end, { desc = "Toggle bottom terminal" })

map("n", "<A-Up>", ":resize +2<CR>")
map("n", "<A-Down>", ":resize -2<CR>")

map("n", "<leader>qa", ":confirm qa<CR>", { desc = "Quit all with save check" })

--map("n", "<leader>cp", ":CccPick<CR>", { desc = "Color Picker" })
-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
