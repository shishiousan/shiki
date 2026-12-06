# Shiki theme for tmux: Shiki Natsu Hiru — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#FFFFFF,fg=#556465"
set -g message-style "bg=#DDE7E7,fg=#152223"
set -g message-command-style "bg=#DDE7E7,fg=#152223"
set -g mode-style "bg=#C6DDE7,fg=#152223"
set -g pane-border-style "fg=#BEC8C9"
set -g pane-active-border-style "fg=#14719C"
set -g display-panes-active-colour "#14719C"
set -g display-panes-colour "#789194"
set -g clock-mode-colour "#14719C"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#FFFFFF,fg=#789194"
setw -g window-status-current-style "bg=#DDE7E7,fg=#152223,bold"
setw -g window-status-format " #I #W#[fg=#AE1C3F]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#14719C]#I#[fg=default] #W#[fg=#AE1C3F]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#14719C,fg=#F4FCFC,bold] #S #[default] "
set -g status-right "#[fg=#789194]%Y-%m-%d #[fg=#14719C]%H:%M "
