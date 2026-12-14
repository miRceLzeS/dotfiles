local M = {}

function M.set_kitty_var(active)
  local value = active and "=MQ==" or ""
  local sequence = "\x1b]1337;SetUserVar=IS_NVIM"
      .. value .. "\x07"

  vim.api.nvim_ui_send(sequence)
end

function M.setup()
  if not vim.env.KITTY_WINDOW_ID then
    vim.notify("plugin is disabled since it only works in kitty", vim.log.levels.WARN)
    return
  end

  M.directions = {
    h = "left",
    j = "down",
    k = "up",
    l = "right",
  }
end

function M.navigate(key)
  assert(M.directions ~= nil, "plugin has not been setup")

  local current_win = vim.api.nvim_get_current_win()
  vim.cmd.wincmd(key)
  if vim.api.nvim_get_current_win() ~= current_win then
    return
  end

  vim.system({
    "kitten",
    "@",
    "action",
    "neighboring_window",
    M.directions[key],
  })
end

local group = vim.api.nvim_create_augroup("Kitty", { clear = true })

vim.api.nvim_create_autocmd({ "VimEnter", "VimResume", "UIEnter" }, {
  group = group,
  callback = function() M.set_kitty_var(true) end,
})

vim.api.nvim_create_autocmd({ "VimLeave", "VimSuspend" }, {
  group = group,
  callback = function() M.set_kitty_var(false) end,
})

return M
