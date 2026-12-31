local M = {}

function M.resize(dir, step)
  local win = vim.fn.winnr()
  step = step or 2

  -- ignore floating window
  if vim.api.nvim_win_get_config(0).relative ~= "" then
    return
  end

  if dir == "h" or dir == "l" then
    local offset = dir == "h" and -step or step

    if vim.fn.winnr("l") ~= win then
      vim.fn.win_move_separator(win, offset)
    elseif vim.fn.winnr("h") ~= win then
      vim.fn.win_move_separator(vim.fn.winnr("h"), offset)
    end
  elseif dir == "k" or dir == "j" then
    local offset = dir == "k" and -step or step

    if vim.fn.winnr("j") ~= win then
      vim.fn.win_move_statusline(win, offset)
    elseif vim.fn.winnr("k") ~= win then
      vim.fn.win_move_statusline(vim.fn.winnr("k"), offset)
    end
  end
end

return M
