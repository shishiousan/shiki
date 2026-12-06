# Shiki theme for tmux: Shiki Haru Yuu — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#2D1418,fg=#B2999B"
set -g message-style "bg=#48282D,fg=#F1D6D9"
set -g message-command-style "bg=#48282D,fg=#F1D6D9"
set -g mode-style "bg=#643F46,fg=#F1D6D9"
set -g pane-border-style "fg=#654045"
set -g pane-active-border-style "fg=#FAAABE"
set -g display-panes-active-colour "#FAAABE"
set -g display-panes-colour "#946E73"
set -g clock-mode-colour "#FAAABE"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#2D1418,fg=#946E73"
setw -g window-status-current-style "bg=#48282D,fg=#F1D6D9,bold"
setw -g window-status-format " #I #W#[fg=#DD8F8F]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#FAAABE]#I#[fg=default] #W#[fg=#DD8F8F]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#FAAABE,fg=#321B1E,bold] #S #[default] "
set -g status-right "#[fg=#946E73]%Y-%m-%d #[fg=#FAAABE]%H:%M "
