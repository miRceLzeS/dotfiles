if test (uname) = Darwin
  if test -x /opt/homebrew/bin/brew
    /opt/homebrew/bin/brew shellenv fish | source
  end

  set -l lldb_dap (xcrun --find lldb-dap 2>/dev/null)
  if test -n "$lldb_dap"
    fish_add_path (dirname "$lldb_dap")
  end
end

