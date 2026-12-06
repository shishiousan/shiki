# Shiki theme for tmux: Shiki Fuyu Yoru — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#050E16,fg=#8A949B"
set -g message-style "bg=#16232D,fg=#CFD9E1"
set -g message-command-style "bg=#16232D,fg=#CFD9E1"
set -g mode-style "bg=#273F46,fg=#CFD9E1"
set -g pane-border-style "fg=#2C3B47"
set -g pane-active-border-style "fg=#7CC2CA"
set -g display-panes-active-colour "#7CC2CA"
set -g display-panes-colour "#616F7B"
set -g clock-mode-colour "#7CC2CA"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#050E16,fg=#616F7B"
setw -g window-status-current-style "bg=#16232D,fg=#CFD9E1,bold"
setw -g window-status-format " #I #W#[fg=#F37984]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#7CC2CA]#I#[fg=default] #W#[fg=#F37984]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#7CC2CA,fg=#0B141B,bold] #S #[default] "
set -g status-right "#[fg=#616F7B]%Y-%m-%d #[fg=#7CC2CA]%H:%M "
