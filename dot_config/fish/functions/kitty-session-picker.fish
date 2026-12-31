set -l session_dir "$HOME/.local/share/kitty/sessions"

# Select a session
set -l selected (
  fd \
    --type f \
    --max-depth 1 \
    --extension kitty-session \
    --case-sensitive \
    --format '{/.}' \
    . "$session_dir" \
    | sort \
    | fzf \
        --height=100% \
        --margin=0 \
        --padding=0 \
        --border=none \
        --list-border=rounded \
        --info=hidden \
        --layout=reverse \
        --cycle \
        --no-preview \
        --prompt="Session ❯ "
)

# Switch to selected session
if test -n "$selected"
  set -l session_path "$session_dir/$selected.kitty-session"
  kitty @ action goto_session "$session_path"
end
