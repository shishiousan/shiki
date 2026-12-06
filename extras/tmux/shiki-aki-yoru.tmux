# Shiki theme for tmux: Shiki Aki Yoru — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#130913,fg=#989098"
set -g message-style "bg=#2A1C29,fg=#DED4DD"
set -g message-command-style "bg=#2A1C29,fg=#DED4DD"
set -g mode-style "bg=#492E34,fg=#DED4DD"
set -g pane-border-style "fg=#433342"
set -g pane-active-border-style "fg=#DE8B83"
set -g display-panes-active-colour "#DE8B83"
set -g display-panes-colour "#766975"
set -g clock-mode-colour "#DE8B83"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#130913,fg=#766975"
setw -g window-status-current-style "bg=#2A1C29,fg=#DED4DD,bold"
setw -g window-status-format " #I #W#[fg=#DE8B83]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#DE8B83]#I#[fg=default] #W#[fg=#DE8B83]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#DE8B83,fg=#190F18,bold] #S #[default] "
set -g status-right "#[fg=#766975]%Y-%m-%d #[fg=#DE8B83]%H:%M "
