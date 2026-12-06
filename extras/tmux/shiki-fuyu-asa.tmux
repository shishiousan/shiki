# Shiki theme for tmux: Shiki Fuyu Asa — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#EDFCFE,fg=#4E5D60"
set -g message-style "bg=#CEDEE1,fg=#2C3B3D"
set -g message-command-style "bg=#CEDEE1,fg=#2C3B3D"
set -g mode-style "bg=#BBD7DA,fg=#2C3B3D"
set -g pane-border-style "fg=#AEC0C3"
set -g pane-active-border-style "fg=#00797F"
set -g display-panes-active-colour "#00797F"
set -g display-panes-colour "#708B90"
set -g clock-mode-colour "#00797F"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#EDFCFE,fg=#708B90"
setw -g window-status-current-style "bg=#CEDEE1,fg=#2C3B3D,bold"
setw -g window-status-format " #I #W#[fg=#A34E4D]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#00797F]#I#[fg=default] #W#[fg=#A34E4D]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#00797F,fg=#E6F3F5,bold] #S #[default] "
set -g status-right "#[fg=#708B90]%Y-%m-%d #[fg=#00797F]%H:%M "
