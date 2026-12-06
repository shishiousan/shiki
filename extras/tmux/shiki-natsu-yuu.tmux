# Shiki theme for tmux: Shiki Natsu Yuu — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#2C1518,fg=#B2989B"
set -g message-style "bg=#462A2D,fg=#F1D6D9"
set -g message-command-style "bg=#462A2D,fg=#F1D6D9"
set -g mode-style "bg=#494357,fg=#F1D6D9"
set -g pane-border-style "fg=#624145"
set -g pane-active-border-style "fg=#7DB3FF"
set -g display-panes-active-colour "#7DB3FF"
set -g display-panes-colour "#946F72"
set -g clock-mode-colour "#7DB3FF"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#2C1518,fg=#946F72"
setw -g window-status-current-style "bg=#462A2D,fg=#F1D6D9,bold"
setw -g window-status-format " #I #W#[fg=#F57F82]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#7DB3FF]#I#[fg=default] #W#[fg=#F57F82]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#7DB3FF,fg=#311C1F,bold] #S #[default] "
set -g status-right "#[fg=#946F72]%Y-%m-%d #[fg=#7DB3FF]%H:%M "
