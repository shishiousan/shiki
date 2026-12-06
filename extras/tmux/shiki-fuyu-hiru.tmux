# Shiki theme for tmux: Shiki Fuyu Hiru — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#FFFFFF,fg=#566369"
set -g message-style "bg=#DFE6E9,fg=#162126"
set -g message-command-style "bg=#DFE6E9,fg=#162126"
set -g mode-style "bg=#C7DDE1,fg=#162126"
set -g pane-border-style "fg=#C0C7CB"
set -g pane-active-border-style "fg=#00787F"
set -g display-panes-active-colour "#00787F"
set -g display-panes-colour "#7B909A"
set -g clock-mode-colour "#00787F"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#FFFFFF,fg=#7B909A"
setw -g window-status-current-style "bg=#DFE6E9,fg=#162126,bold"
setw -g window-status-format " #I #W#[fg=#A13738]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#00787F]#I#[fg=default] #W#[fg=#A13738]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#00787F,fg=#F6FBFE,bold] #S #[default] "
set -g status-right "#[fg=#7B909A]%Y-%m-%d #[fg=#00787F]%H:%M "
