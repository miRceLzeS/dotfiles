# https://github.com/OsiPog/kitty-tab-switcher
# SPDX-License-Identifier: MIT
# Copyright (c) 2025 osipog

# Get all tabs, including their ids and focused status
set -l tab_info (kitty @ ls | jq -c '[
  .[].tabs[]
  | (.windows | first) as $window
  | {
      title: ([
          .title,
          ($window | .cwd)
      ] | join("\t")),
      id,
      is_focused,
      lines: $window | .lines,
      first_window_id: $window | .id
  }
]
    | sort_by(.title)
    | reverse
    | sort_by(.is_focused)
    | reverse
')

# Generate preview files that can be used by fzf
for item in (printf '%s\n' "$tab_info" | jq -c '.[]')
  set -l tab_id (echo "$item" | jq -r '.id')
  set -l window_id (echo "$item" | jq -r '.first_window_id')
  set -l filename "/tmp/kitty-tab-switcher-preview-tab-id-$tab_id"

  kitty @ launch \
      --source-window="id:$window_id" \
      --stdin-source=@screen \
      --stdin-add-formatting \
      --type=background \
      tee "$filename" \
      > /dev/null
end

set -l tab_count (echo "$tab_info" | jq 'length')

if test "$tab_count" -eq 0
  exit 0
end

set -l line_height (echo "$tab_info" | jq 'first | .lines')

# prompt (1) + divider (1) + list-border (2)
set -l list_line_height (math "$tab_count + 1 + 1 + 2")
set -l preview_percent_height 0

if test "$line_height" -gt "$list_line_height"
  set preview_percent_height (math -s 0 \
      "($line_height - $list_line_height) * 100 / $line_height")
end

set -l preview_offset (math "$list_line_height + 2")

# Use fzf to fuzzy search the tab titles
set -l selected (echo "$tab_info" \
  | jq -r '.[] | (.id | tostring) + " | " + .title' \
  | fzf \
      --height=100% \
      --margin=0 \
      --padding=0 \
      --border=none \
      --list-border=rounded \
      --info=hidden \
      --layout=reverse \
      --cycle \
      --preview-window="down,$preview_percent_height%,+$preview_offset,noinfo,border-none,nofollow,nocycle" \
      --preview='cat /tmp/kitty-tab-switcher-preview-tab-id-{1}')

# If a tab was selected, focus on that tab using its ID
if test -n "$selected"
  set -l tab_id (string split -f 1 ' | ' -- "$selected")
  kitty @ focus-tab --match "id:$tab_id"
else
  echo "No tab selected or operation cancelled."
end
