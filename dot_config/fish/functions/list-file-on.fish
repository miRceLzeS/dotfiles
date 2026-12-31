function list-file-on --description "Display file-tree under current directory on given window"
  set -q KITTY_WINDOW_ID; or return 1

  if not set -q argv[1]
    echo "Usage: list-file-on <kitty-window-id>"
    return 1
  end

  if not string match -qr '^[0-9]+$' -- "$argv[1]"
    echo "Invalid window ID"
    return 1
  end

  if test "$argv[1]" = "$KITTY_WINDOW_ID"
    echo "Cannot synchronize with itself"
    return 1
  end

  set -g KITTY_LS_PANE "$argv[1]"
end

