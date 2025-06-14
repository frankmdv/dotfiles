local utils = require("utils.maps")

-- Windows
vim.keymap.set("n", "<leader>wd", "<C-W>c", { desc = "delete window" })
vim.keymap.set("n", "<leader>wx", "<cmd>split<cr>", { desc = "vertical split" })
vim.keymap.set("n", "<leader>wy", "<cmd>vsplit<cr>", { desc = "horizontal split" })

-- Buffers
vim.keymap.set("n", "<tab>", "<cmd>bn<cr>", { desc = "next buffer" })
vim.keymap.set("n", "<S-tab>", "<cmd>bp<cr>", { desc = "prev buffer" })
vim.keymap.set("n", "<C-s>", ":w<cr>", { desc = "save buffer" })
vim.keymap.set("n", "<M-s>", ":wq<cr>", { desc = "save and exit buffer" })
vim.keymap.set("n", "<C-q>", function()
  local modified = vim.api.nvim_buf_get_option(0, "modified")

  if not modified then
    vim.cmd("q!")
    return
  end

  local answer = vim.fn.input("¿exit without saving? (y/n): ")
  if answer:lower() == "y" then
    vim.cmd("q!")
  else
    vim.notify("instruction cancelled", vim.log.levels.INFO, { title = "aborted exit" })
  end
end, { desc = "confirm forced exit" })

-- Jump history
vim.keymap.set("n", "<C-i>", "<C-i>", { desc = "forward nav in the jump history" })


-- Increment and decrement
vim.keymap.set("n", "+", "<C-a>", { desc = "increment value" })
vim.keymap.set("n", "-", "<C-x>", { desc = "decrement value" })


-- Command mode
vim.keymap.set({ "n", "v" }, ";", ":", { desc = "enter to command mode" })
