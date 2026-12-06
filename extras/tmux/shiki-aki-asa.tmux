# Shiki theme for tmux: Shiki Aki Asa — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#FFF7F1,fg=#645951"
set -g message-style "bg=#E7D7CD,fg=#40352E"
set -g message-command-style "bg=#E7D7CD,fg=#40352E"
set -g mode-style "bg=#EACABE,fg=#40352E"
set -g pane-border-style "fg=#C9B9AE"
set -g pane-active-border-style "fg=#A74D39"
set -g display-panes-active-colour "#A74D39"
set -g display-panes-colour "#968275"
set -g clock-mode-colour "#A74D39"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#FFF7F1,fg=#968275"
setw -g window-status-current-style "bg=#E7D7CD,fg=#40352E,bold"
setw -g window-status-format " #I #W#[fg=#A74D39]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#A74D39]#I#[fg=default] #W#[fg=#A74D39]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#A74D39,fg=#FAEEE6,bold] #S #[default] "
set -g status-right "#[fg=#968275]%Y-%m-%d #[fg=#A74D39]%H:%M "
