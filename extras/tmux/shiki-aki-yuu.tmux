# Shiki theme for tmux: Shiki Aki Yuu — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#2B170A,fg=#B09C8F"
set -g message-style "bg=#462C1C,fg=#EFD9CC"
set -g message-command-style "bg=#462C1C,fg=#EFD9CC"
set -g mode-style "bg=#60392B,fg=#EFD9CC"
set -g pane-border-style "fg=#624432"
set -g pane-active-border-style "fg=#EB8974"
set -g display-panes-active-colour "#EB8974"
set -g display-panes-colour "#91725F"
set -g clock-mode-colour "#EB8974"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#2B170A,fg=#91725F"
setw -g window-status-current-style "bg=#462C1C,fg=#EFD9CC,bold"
setw -g window-status-format " #I #W#[fg=#EB8974]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#EB8974]#I#[fg=default] #W#[fg=#EB8974]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#EB8974,fg=#311E12,bold] #S #[default] "
set -g status-right "#[fg=#91725F]%Y-%m-%d #[fg=#EB8974]%H:%M "
