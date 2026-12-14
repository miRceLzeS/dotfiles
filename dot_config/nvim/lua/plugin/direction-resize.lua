local M = {}

function M.resize(dir, amount)
  local fn = vim.fn
  local api = vim.api
  local win = api.nvim_get_current_win()
  local nr = fn.winnr()

  amount = amount or 3

  -- ignore floating window
  if api.nvim_win_get_config(win).relative ~= "" then return end

  if dir == "h" or dir == "l" then
    local offset = dir == "h" and -amount or amount

    if fn.winnr("l") ~= nr then
      fn.win_move_separator(win, offset)
    elseif fn.winnr("h") ~= nr then
      fn.win_move_separator(fn.winnr("h"), offset)
    end
  elseif dir == "k" or dir == "j" then
    local offset = dir == "k" and -amount or amount

    if fn.winnr("j") ~= nr then
      fn.win_move_statusline(win, offset)
    elseif fn.winnr("k") ~= nr then
      fn.win_move_statusline(fn.winnr("k"), offset)
    end
  end
end

return M
