# Shiki theme for tmux: Shiki Aki Yuu — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#2D160F,fg=#B19A93"
set -g message-style "bg=#482A22,fg=#F1D8D0"
set -g message-command-style "bg=#482A22,fg=#F1D8D0"
set -g mode-style "bg=#63362A,fg=#F1D8D0"
set -g pane-border-style "fg=#644238"
set -g pane-active-border-style "fg=#F68262"
set -g display-panes-active-colour "#F68262"
set -g display-panes-colour "#936F66"
set -g clock-mode-colour "#F68262"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#2D160F,fg=#936F66"
setw -g window-status-current-style "bg=#482A22,fg=#F1D8D0,bold"
setw -g window-status-format " #I #W#[fg=#F68262]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#F68262]#I#[fg=default] #W#[fg=#F68262]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#F68262,fg=#321C16,bold] #S #[default] "
set -g status-right "#[fg=#936F66]%Y-%m-%d #[fg=#F68262]%H:%M "
