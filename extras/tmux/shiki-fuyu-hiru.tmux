# Shiki theme for tmux: Shiki Fuyu Hiru — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#FFFFFF,fg=#566369"
set -g message-style "bg=#DFE6E9,fg=#162126"
set -g message-command-style "bg=#DFE6E9,fg=#162126"
set -g mode-style "bg=#CEDBDE,fg=#162126"
set -g pane-border-style "fg=#C0C7CB"
set -g pane-active-border-style "fg=#477175"
set -g display-panes-active-colour "#477175"
set -g display-panes-colour "#7B909A"
set -g clock-mode-colour "#477175"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#FFFFFF,fg=#7B909A"
setw -g window-status-current-style "bg=#DFE6E9,fg=#162126,bold"
setw -g window-status-format " #I #W#[fg=#AB272F]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#477175]#I#[fg=default] #W#[fg=#AB272F]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#477175,fg=#F6FBFE,bold] #S #[default] "
set -g status-right "#[fg=#7B909A]%Y-%m-%d #[fg=#477175]%H:%M "
