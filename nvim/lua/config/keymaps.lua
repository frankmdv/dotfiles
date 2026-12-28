local map = vim.keymap.set

-- Limpiar búsqueda
map("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Guardar / salir
map({ "n", "i", "x" }, "<C-s>", "<cmd>w<CR><Esc>", { desc = "Guardar" })
map("n", "<leader>qq", "<cmd>qa<CR>", { desc = "Salir de todo" })

-- Moverse entre ventanas
map("n", "<C-h>", "<C-w>h", { desc = "Ventana izquierda" })
map("n", "<C-j>", "<C-w>j", { desc = "Ventana abajo" })
map("n", "<C-k>", "<C-w>k", { desc = "Ventana arriba" })
map("n", "<C-l>", "<C-w>l", { desc = "Ventana derecha" })

-- Redimensionar
map("n", "<C-Up>", "<cmd>resize +2<CR>")
map("n", "<C-Down>", "<cmd>resize -2<CR>")
map("n", "<C-Left>", "<cmd>vertical resize -2<CR>")
map("n", "<C-Right>", "<cmd>vertical resize +2<CR>")

-- Buffers
map("n", "<S-h>", "<cmd>bprevious<CR>", { desc = "Buffer anterior" })
map("n", "<S-l>", "<cmd>bnext<CR>", { desc = "Buffer siguiente" })
map("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Cerrar buffer" })
map("n", "<leader>bo", "<cmd>%bdelete|edit #|bdelete #<CR>", { desc = "Cerrar otros buffers" })

-- Mover líneas
map("n", "<A-j>", "<cmd>m .+1<CR>==", { desc = "Mover línea abajo" })
map("n", "<A-k>", "<cmd>m .-2<CR>==", { desc = "Mover línea arriba" })
map("x", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Mover selección abajo", silent = true })
map("x", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Mover selección arriba", silent = true })

-- Indentar sin perder la selección
map("x", "<", "<gv")
map("x", ">", ">gv")

-- Movimiento por líneas visuales cuando hay wrap
map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true })

-- Pegar sin pisar el registro
map("x", "p", [["_dP]], { desc = "Pegar sin sobrescribir registro" })

-- Diagnósticos
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Diagnóstico de línea" })

-- Terminal
map("t", "<Esc><Esc>", [[<C-\><C-n>]], { desc = "Salir de modo terminal" })
