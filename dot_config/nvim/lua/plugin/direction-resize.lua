local M = {}

function M.resize(dir, step)
  local fn = vim.fn
  local win = fn.winnr()
  step = step or 2

  -- ignore floating window
  if vim.api.nvim_win_get_config(0).relative ~= "" then
    return
  end

  if dir == "h" or dir == "l" then
    local offset = dir == "h" and -step or step

    if fn.winnr("l") ~= win then
      fn.win_move_separator(win, offset)
    elseif fn.winnr("h") ~= win then
      fn.win_move_separator(fn.winnr("h"), offset)
    end
  elseif dir == "k" or dir == "j" then
    local offset = dir == "k" and -step or step

    if fn.winnr("j") ~= win then
      fn.win_move_statusline(win, offset)
    elseif fn.winnr("k") ~= win then
      fn.win_move_statusline(fn.winnr("k"), offset)
    end
  end
end

return M
