# Shiki theme for tmux: Shiki Haru Yuu — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#2E1512,fg=#B29996"
set -g message-style "bg=#492925,fg=#F1D7D3"
set -g message-command-style "bg=#492925,fg=#F1D7D3"
set -g mode-style "bg=#634144,fg=#F1D7D3"
set -g pane-border-style "fg=#65413C"
set -g pane-active-border-style "fg=#EFAFC8"
set -g display-panes-active-colour "#EFAFC8"
set -g display-panes-colour "#956F6B"
set -g clock-mode-colour "#EFAFC8"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#2E1512,fg=#956F6B"
setw -g window-status-current-style "bg=#492925,fg=#F1D7D3,bold"
setw -g window-status-format " #I #W#[fg=#E58C7F]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#EFAFC8]#I#[fg=default] #W#[fg=#E58C7F]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#EFAFC8,fg=#331C19,bold] #S #[default] "
set -g status-right "#[fg=#956F6B]%Y-%m-%d #[fg=#EFAFC8]%H:%M "
