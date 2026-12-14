# Kitty pane directory synchronization
function _kitty_sync_ls --on-event fish_postexec
  set -q KITTY_WINDOW_ID; or return

  set -q KITTY_LS_PANE; or return

  # Prevent sending commands to itself
  test "$KITTY_LS_PANE" != "$KITTY_WINDOW_ID"; or return

  set -l dir (string escape -- "$PWD")

  # Send the refresh command to the target pane
  printf "clear && cd -- %s && lsd -Al\r" "$dir" | \
    kitten @ send-text \
    --match "id:$KITTY_LS_PANE" \
    --stdin
end

function list-file-on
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

function list-file-off
  set -e KITTY_LS_PANE
end

