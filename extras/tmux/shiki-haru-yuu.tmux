# Shiki theme for tmux: Shiki Haru Yuu — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#2D1418,fg=#B2999B"
set -g message-style "bg=#48282D,fg=#F1D6D9"
set -g message-command-style "bg=#48282D,fg=#F1D6D9"
set -g mode-style "bg=#624046,fg=#F1D6D9"
set -g pane-border-style "fg=#654045"
set -g pane-active-border-style "fg=#F2AEBF"
set -g display-panes-active-colour "#F2AEBF"
set -g display-panes-colour "#946E73"
set -g clock-mode-colour "#F2AEBF"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#2D1418,fg=#946E73"
setw -g window-status-current-style "bg=#48282D,fg=#F1D6D9,bold"
setw -g window-status-format " #I #W#[fg=#E58B87]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#F2AEBF]#I#[fg=default] #W#[fg=#E58B87]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#F2AEBF,fg=#321B1E,bold] #S #[default] "
set -g status-right "#[fg=#946E73]%Y-%m-%d #[fg=#F2AEBF]%H:%M "
