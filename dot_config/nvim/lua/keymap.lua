local M = {}

-- [NOTE] helper functions
function M.map(mode, lhs, rhs, opts)
  local options = { noremap = true, silent = true }

  if opts then
    options = vim.tbl_extend("force", options, opts)
  end
  vim.keymap.set(mode, lhs, rhs, options)
end

function M.del(mode, lhs, opts)
  pcall(vim.keymap.del, mode, lhs, opts)
end

function M.nop(mode, lhs)
  vim.keymap.set(mode, lhs, "<Nop>", { noremap = true, silent = true })
end

-- [NOTE] actions inside buffer
-- === misc & muscle memory ===
M.nop({ "n", "v" }, "s")
M.nop({ "n", "v" }, "S")
M.nop({ "n", "v", "i" }, "<C-n>")
M.nop({ "n", "v", "i" }, "<C-p>")

local ctrl_l = vim.fn.maparg("<C-l>", "n")
M.map("n", "<Esc>", "<Esc>" .. ctrl_l)
M.map("t", "<Esc>", "<C-\\><C-n>")

M.map("n", "<Leader><Space>", ":")

M.map("n", "<C-u>", "<C-u>zz")
M.map("n", "<C-d>", "<C-d>zz")

-- === navigation ===
M.map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true })
M.map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true })
M.map({ "n", "x" }, "<Up>", "v:count == 0 ? 'gk' : 'k'", { expr = true })
M.map({ "n", "x" }, "<Down>", "v:count == 0 ? 'gj' : 'j'", { expr = true })

M.map("n", "n", "'Nn'[v:searchforward].'zv'", { expr = true })
M.map("n", "N", "'nN'[v:searchforward].'zv'", { expr = true })
M.map("x", "n", "'Nn'[v:searchforward]", { expr = true })
M.map("x", "N", "'nN'[v:searchforward]", { expr = true })

-- === editing ===
M.map("n", "K", function()
  if vim.fn.line(".") > 1 then
    vim.cmd("normal! kJ")
  end
end, { desc = "Join to previous line" })

M.map("n", "<M-Up>", "<Cmd>m .-2<CR>==")
M.map("n", "<M-Down>", "<Cmd>m .+1<CR>==")
M.map("x", "<M-Up>", ":m '<-2<CR>gv=gv")
M.map("x", "<M-Down>", ":m '>+1<CR>gv=gv")
M.map("i", "<M-Up>", "<Esc><Cmd>m .-2<CR>==gi")
M.map("i", "<M-Down>", "<Esc><Cmd>m .+1<CR>==gi")

M.map("n", "<M-Left>", "<<")
M.map("n", "<M-Right>", ">>")
M.map("x", "<M-Left>", "<gv")
M.map("x", "<M-Right>", ">gv")

M.map("n", "<M-d>", "mzyyp`zj", { desc = "Duplicate current line" })

M.map("x", "<Leader>y", '"+y')
M.map("x", "<Leader>ry", function() require("util").get_ref_from_selected() end)

-- [NOTE] actions over neovim elements
-- === window ===
M.map("n", "<C-s>k", "<Cmd>aboveleft split<CR>")
M.map("n", "<C-s>j", "<Cmd>split<CR>")
M.map("n", "<C-s>h", "<Cmd>leftabove vsplit<CR>")
M.map("n", "<C-s>l", "<Cmd>rightbelow vsplit<CR>")

-- === buffer ===
M.map({ "n", "x" }, "<Leader>bb", ":buffer ", { silent = false })

M.map({ "n", "x" }, "<Leader>nb", "<Cmd>enew<CR>")
M.map({ "n", "x" }, "<Leader>db", "<Cmd>bdelete<CR>")

M.map({ "n", "x" }, "<Leader>rb", "<Cmd>edit!<CR>")

-- === tab ===
M.map({ "n", "x" }, "[<Tab>", "<Cmd>tabprevious<CR>")
M.map({ "n", "x" }, "]<Tab>", "<Cmd>tabnext<CR>")

M.map({ "n", "x" }, "<Leader>n<Tab>", "<Cmd>tabnew<CR>")
M.map({ "n", "x" }, "<Leader>o<Tab>", "<Cmd>tabonly<CR>")

-- === diagnostic ===
M.map({ "n", "x" }, "<Leader>ud", vim.diagnostic.open_float)

M.map({ "n", "x" }, "<Leader>d", function()
  vim.diagnostic.setloclist({ open = true, title = "Local Diagnostics" })
end)

M.map({ "n", "x" }, "<Leader>D", function()
  vim.diagnostic.setqflist({ open = true, title = "Workspace Diagnostics" })
end)

-- === vim.pack ===
M.map("n", "<Leader>ph", "<Cmd>checkhealth vim.pack<Enter>")
M.map("n", "<Leader>pu", vim.pack.update)

-- [NOTE] actions integrated with external tools
-- === config ===
M.map("n", "<Leader><Enter>", function()
  local res = vim.system({ "chezmoi", "apply" }, { text = true }):wait()
  if res.code ~= 0 then
    vim.notify(res.stderr, vim.log.levels.ERROR)
    return
  end

  vim.cmd("restart")
end, { desc = "Reload configuration" })

return M
