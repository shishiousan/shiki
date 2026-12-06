# Shiki theme for tmux: Shiki Aki Yoru — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#130913,fg=#989098"
set -g message-style "bg=#2A1C29,fg=#DED4DD"
set -g message-command-style "bg=#2A1C29,fg=#DED4DD"
set -g mode-style "bg=#4E2B30,fg=#DED4DD"
set -g pane-border-style "fg=#433342"
set -g pane-active-border-style "fg=#F47B73"
set -g display-panes-active-colour "#F47B73"
set -g display-panes-colour "#766975"
set -g clock-mode-colour "#F47B73"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#130913,fg=#766975"
setw -g window-status-current-style "bg=#2A1C29,fg=#DED4DD,bold"
setw -g window-status-format " #I #W#[fg=#F47B73]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#F47B73]#I#[fg=default] #W#[fg=#F47B73]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#F47B73,fg=#190F18,bold] #S #[default] "
set -g status-right "#[fg=#766975]%Y-%m-%d #[fg=#F47B73]%H:%M "
