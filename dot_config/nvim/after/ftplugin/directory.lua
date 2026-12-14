local keymap = require("keymap")

keymap.map("n", "H", "<Plug>(nvim-dir-up)", {
  buffer = true,
  desc = "Open parent directory",
})

keymap.map("n", "L", "<Plug>(nvim-dir-open)", {
  buffer = true,
  desc = "Open file or directory",
})

keymap.map("n", "<CR>", "<Plug>(nvim-dir-open)", {
  buffer = true,
  desc = "Open file or directory",
})
