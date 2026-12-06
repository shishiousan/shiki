# Shiki theme for tmux: Shiki Natsu Yoru (四季・夏・夜) — github.com/shishiousan/shiki
# 使い方: tmux.conf に source-file ~/path/to/このファイル

set -g status-style "bg=#050E17,fg=#8A939C"
set -g message-style "bg=#16232E,fg=#CFD9E2"
set -g message-command-style "bg=#16232E,fg=#CFD9E2"
set -g mode-style "bg=#283A50,fg=#CFD9E2"
set -g pane-border-style "fg=#2C3B48"
set -g pane-active-border-style "fg=#84B0F0"
set -g display-panes-active-colour "#84B0F0"
set -g display-panes-colour "#616F7B"
set -g clock-mode-colour "#84B0F0"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#050E17,fg=#616F7B"
setw -g window-status-current-style "bg=#16232E,fg=#CFD9E2,bold"
setw -g window-status-format " #I #W#[fg=#E6848A]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#84B0F0]#I#[fg=default] #W#[fg=#E6848A]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#84B0F0,fg=#0A141C,bold] #S #[default] "
set -g status-right "#[fg=#616F7B]%Y-%m-%d #[fg=#84B0F0]%H:%M "
