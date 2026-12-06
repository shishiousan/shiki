# Shiki theme for tmux: Shiki Aki Yoru — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#140911,fg=#9A8F96"
set -g message-style "bg=#2B1C27,fg=#DFD4DB"
set -g message-command-style "bg=#2B1C27,fg=#DFD4DB"
set -g mode-style "bg=#4A2E34,fg=#DFD4DB"
set -g pane-border-style "fg=#453340"
set -g pane-active-border-style "fg=#DE8A87"
set -g display-panes-active-colour "#DE8A87"
set -g display-panes-colour "#786973"
set -g clock-mode-colour "#DE8A87"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#140911,fg=#786973"
setw -g window-status-current-style "bg=#2B1C27,fg=#DFD4DB,bold"
setw -g window-status-format " #I #W#[fg=#DE8A87]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#DE8A87]#I#[fg=default] #W#[fg=#DE8A87]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#DE8A87,fg=#1A0F17,bold] #S #[default] "
set -g status-right "#[fg=#786973]%Y-%m-%d #[fg=#DE8A87]%H:%M "
