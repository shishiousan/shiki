# Shiki theme for tmux: Shiki Aki Hiru — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#FFFFFF,fg=#695F57"
set -g message-style "bg=#EAE3DD,fg=#261D17"
set -g message-command-style "bg=#EAE3DD,fg=#261D17"
set -g mode-style "bg=#F0CEC3,fg=#261D17"
set -g pane-border-style "fg=#CCC4BE"
set -g pane-active-border-style "fg=#A92F14"
set -g display-panes-active-colour "#A92F14"
set -g display-panes-colour "#9B897C"
set -g clock-mode-colour "#A92F14"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#FFFFFF,fg=#9B897C"
setw -g window-status-current-style "bg=#EAE3DD,fg=#261D17,bold"
setw -g window-status-format " #I #W#[fg=#A92F14]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#A92F14]#I#[fg=default] #W#[fg=#A92F14]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#A92F14,fg=#FFF9F5,bold] #S #[default] "
set -g status-right "#[fg=#9B897C]%Y-%m-%d #[fg=#A92F14]%H:%M "
