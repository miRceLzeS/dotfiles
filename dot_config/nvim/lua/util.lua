local M = {}

function M.getroot()
  local root = vim.fn.getcwd()

  for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
    if client.config and client.config.root_dir and client.config.root_dir ~= "" then
      root = client.config.root_dir
      break
    end
  end

  return root
end

function M.rel_to_base(path, base)
  local target = vim.fs.normalize(vim.fs.abspath(path))
  if not base then
    base = vim.fs.normalize(vim.fs.abspath(vim.fn.getcwd()))
  end

  local rel = vim.fs.relpath(base, target)
  if rel then
    return rel == "" and "." or rel
  end

  local up = ".."

  for parent in vim.fs.parents(base) do
    rel = vim.fs.relpath(parent, target)

    if rel then
      return rel == "" and up or vim.fs.joinpath(up, rel)
    end

    up = up .. "/.."
  end

  return target
end

function M.get_ref_from_selected()
  local file = vim.api.nvim_buf_get_name(0)
  if file == "" then return end
  file = M.rel_to_base(file, M.getroot())

  -- get position
  local start, fin = vim.fn.getpos("v"), vim.fn.getpos(".")
  local start_row, fin_row = start[2], fin[2]

  -- when select from bottom to top
  if start_row > fin_row then
    start_row, fin_row = fin_row, start_row
  end

  -- format output
  local ref = string.format("%s:%d", file, start_row)
  if start_row ~= fin_row then
    ref = ref .. string.format("-%d", fin_row)
  end

  vim.fn.setreg("+", ref)
  vim.notify("Reference: " .. ref, vim.log.levels.INFO)
  vim.defer_fn(function() vim.cmd("echo ''") end, 2000)
end

return M
