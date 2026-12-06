# Shiki theme for tmux: Shiki Haru Asa — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#FFF6F7,fg=#665758"
set -g message-style "bg=#E9D5D7,fg=#423435"
set -g message-command-style "bg=#E9D5D7,fg=#423435"
set -g mode-style "bg=#E6CBD1,fg=#423435"
set -g pane-border-style "fg=#CBB6B8"
set -g pane-active-border-style "fg=#965C72"
set -g display-panes-active-colour "#965C72"
set -g display-panes-colour "#997F82"
set -g clock-mode-colour "#965C72"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#FFF6F7,fg=#997F82"
setw -g window-status-current-style "bg=#E9D5D7,fg=#423435,bold"
setw -g window-status-format " #I #W#[fg=#A24E52]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#965C72]#I#[fg=default] #W#[fg=#A24E52]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#965C72,fg=#FCECED,bold] #S #[default] "
set -g status-right "#[fg=#997F82]%Y-%m-%d #[fg=#965C72]%H:%M "
