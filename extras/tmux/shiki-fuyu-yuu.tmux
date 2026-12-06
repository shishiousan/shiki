# Shiki theme for tmux: Shiki Fuyu Yuu — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#271723,fg=#AC99A7"
set -g message-style "bg=#3F2B3B,fg=#EBD7E6"
set -g message-command-style "bg=#3F2B3B,fg=#EBD7E6"
set -g mode-style "bg=#42494F,fg=#EBD7E6"
set -g pane-border-style "fg=#5A4355"
set -g pane-active-border-style "fg=#66CCBD"
set -g display-panes-active-colour "#66CCBD"
set -g display-panes-colour "#8C6F85"
set -g clock-mode-colour "#66CCBD"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#271723,fg=#8C6F85"
setw -g window-status-current-style "bg=#3F2B3B,fg=#EBD7E6,bold"
setw -g window-status-format " #I #W#[fg=#E68B82]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#66CCBD]#I#[fg=default] #W#[fg=#E68B82]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#66CCBD,fg=#2C1D29,bold] #S #[default] "
set -g status-right "#[fg=#8C6F85]%Y-%m-%d #[fg=#66CCBD]%H:%M "
