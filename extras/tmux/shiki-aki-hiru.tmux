# Shiki theme for tmux: Shiki Aki Hiru — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#FFFFFF,fg=#685F56"
set -g message-style "bg=#EAE3DD,fg=#261D17"
set -g message-command-style "bg=#EAE3DD,fg=#261D17"
set -g mode-style "bg=#EFCEC3,fg=#261D17"
set -g pane-border-style "fg=#CCC4BE"
set -g pane-active-border-style "fg=#A6331A"
set -g display-panes-active-colour "#A6331A"
set -g display-panes-colour "#9A8A7C"
set -g clock-mode-colour "#A6331A"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#FFFFFF,fg=#9A8A7C"
setw -g window-status-current-style "bg=#EAE3DD,fg=#261D17,bold"
setw -g window-status-format " #I #W#[fg=#A6331A]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#A6331A]#I#[fg=default] #W#[fg=#A6331A]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#A6331A,fg=#FEF9F4,bold] #S #[default] "
set -g status-right "#[fg=#9A8A7C]%Y-%m-%d #[fg=#A6331A]%H:%M "
