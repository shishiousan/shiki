# Shiki theme for tmux: Shiki Fuyu Yoru — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#080D17,fg=#8C929C"
set -g message-style "bg=#1A222E,fg=#D1D8E2"
set -g message-command-style "bg=#1A222E,fg=#D1D8E2"
set -g mode-style "bg=#263E48,fg=#D1D8E2"
set -g pane-border-style "fg=#313A48"
set -g pane-active-border-style "fg=#70C4CC"
set -g display-panes-active-colour "#70C4CC"
set -g display-panes-colour "#646D7C"
set -g clock-mode-colour "#70C4CC"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#080D17,fg=#646D7C"
setw -g window-status-current-style "bg=#1A222E,fg=#D1D8E2,bold"
setw -g window-status-format " #I #W#[fg=#D98C92]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#70C4CC]#I#[fg=default] #W#[fg=#D98C92]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#70C4CC,fg=#0D131C,bold] #S #[default] "
set -g status-right "#[fg=#646D7C]%Y-%m-%d #[fg=#70C4CC]%H:%M "
