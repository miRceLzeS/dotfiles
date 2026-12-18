mkdir -p "$HOME/.local/bin"
fish_add_path "$HOME/.local/bin"

function _kitty_sync_ls --on-event fish_postexec
  set -q KITTY_WINDOW_ID; or return

  set -q KITTY_LS_PANE; or return

  # Prevent sending commands to itself
  test "$KITTY_LS_PANE" != "$KITTY_WINDOW_ID"; or return

  set -l dir (string escape -- "$PWD")

  # Send the refresh command to the target pane
  printf '%s\r' "cd -- $dir && printf '\033[H\033[2J\033[3J' && lpj" | \
    kitten @ send-text \
    --match "id:$KITTY_LS_PANE" \
    --stdin
end

