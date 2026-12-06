# Shiki theme for tmux: Shiki Haru Hiru — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#FFFFFF,fg=#6A5C5F"
set -g message-style "bg=#ECE2E3,fg=#271C1E"
set -g message-command-style "bg=#ECE2E3,fg=#271C1E"
set -g mode-style "bg=#EBD4DE,fg=#271C1E"
set -g pane-border-style "fg=#CDC3C4"
set -g pane-active-border-style "fg=#A05C84"
set -g display-panes-active-colour "#A05C84"
set -g display-panes-colour "#9E878B"
set -g clock-mode-colour "#A05C84"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#FFFFFF,fg=#9E878B"
setw -g window-status-current-style "bg=#ECE2E3,fg=#271C1E,bold"
setw -g window-status-format " #I #W#[fg=#A03934]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#A05C84]#I#[fg=default] #W#[fg=#A03934]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#A05C84,fg=#FFF8F9,bold] #S #[default] "
set -g status-right "#[fg=#9E878B]%Y-%m-%d #[fg=#A05C84]%H:%M "
