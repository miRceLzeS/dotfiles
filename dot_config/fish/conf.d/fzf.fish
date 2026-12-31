if command -q fzf
  set -l fd_excl \
    -E .git \
    -E target \
    -E __pycache__ \
    -E .venv \
    -E dist \
    -E build \
    -E node_modules

  set -gx FZF_DEFAULT_COMMAND '
    fd --unrestricted --type f $fd_excl'

  set -gx FZF_DEFAULT_OPTS "
    --height=45%
    --layout=reverse
    --border=rounded
    --cycle
    --color=fg:#908caa,bg:#191724,hl:#ebbcba
    --color=fg+:#e0def4,bg+:#26233a,hl+:#ebbcba
    --color=border:#403d52,header:#31748f,gutter:#191724
    --color=spinner:#f6c177,info:#9ccfd8
    --color=pointer:#c4a7e7,marker:#eb6f92,prompt:#908caa"

  set -gx FZF_CTRL_T_COMMAND '
    fd --unrestricted --type f $fd_excl . $dir'

  set -gx FZF_CTRL_T_OPTS "
    --preview 'bat -f -n {}'
    --preview-window=right:50%:wrap"

  set -gx FZF_ALT_C_COMMAND '
    fd --unrestricted --type d $fd_excl'

  set -gx FZF_CTRL_R_OPTS "
    --preview 'echo {}'
    --preview-window=down:3:wrap"

  fzf --fish | source

  for mode in default insert
    bind -M $mode --erase ctrl-t
    bind -M $mode --erase ctrl-r
    bind -M $mode --erase alt-c

    bind -M $mode ctrl-alt-f fzf-file-widget
    bind -M $mode ctrl-alt-h fzf-history-widget
    bind -M $mode ctrl-alt-d fzf-cd-widget
  end
end

