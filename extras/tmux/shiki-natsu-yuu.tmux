# Shiki theme for tmux: Shiki Natsu Yuu — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#2C1518,fg=#B2989B"
set -g message-style "bg=#462A2D,fg=#F1D6D9"
set -g message-command-style "bg=#462A2D,fg=#F1D6D9"
set -g mode-style "bg=#4E4057,fg=#F1D6D9"
set -g pane-border-style "fg=#624145"
set -g pane-active-border-style "fg=#9DA9FF"
set -g display-panes-active-colour "#9DA9FF"
set -g display-panes-colour "#946F72"
set -g clock-mode-colour "#9DA9FF"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#2C1518,fg=#946F72"
setw -g window-status-current-style "bg=#462A2D,fg=#F1D6D9,bold"
setw -g window-status-format " #I #W#[fg=#F58174]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#9DA9FF]#I#[fg=default] #W#[fg=#F58174]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#9DA9FF,fg=#311C1F,bold] #S #[default] "
set -g status-right "#[fg=#946F72]%Y-%m-%d #[fg=#9DA9FF]%H:%M "
