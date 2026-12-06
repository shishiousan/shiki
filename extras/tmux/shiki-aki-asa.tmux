# Shiki theme for tmux: Shiki Aki Asa — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#FFF7F1,fg=#645850"
set -g message-style "bg=#E7D7CE,fg=#40352E"
set -g message-command-style "bg=#E7D7CE,fg=#40352E"
set -g mode-style "bg=#F1C6B9,fg=#40352E"
set -g pane-border-style "fg=#C9B8AE"
set -g pane-active-border-style "fg=#BC3518"
set -g display-panes-active-colour "#BC3518"
set -g display-panes-colour "#968174"
set -g clock-mode-colour "#BC3518"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#FFF7F1,fg=#968174"
setw -g window-status-current-style "bg=#E7D7CE,fg=#40352E,bold"
setw -g window-status-format " #I #W#[fg=#BC3518]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#BC3518]#I#[fg=default] #W#[fg=#BC3518]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#BC3518,fg=#FAEDE6,bold] #S #[default] "
set -g status-right "#[fg=#968174]%Y-%m-%d #[fg=#BC3518]%H:%M "
