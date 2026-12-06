# Shiki theme for tmux: Shiki Haru Hiru — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#FFFFFF,fg=#6A5D5F"
set -g message-style "bg=#ECE2E4,fg=#271C1E"
set -g message-command-style "bg=#ECE2E4,fg=#271C1E"
set -g mode-style "bg=#FACEDC,fg=#271C1E"
set -g pane-border-style "fg=#CDC3C5"
set -g pane-active-border-style "fg=#CD277B"
set -g display-panes-active-colour "#CD277B"
set -g display-panes-colour "#9D878C"
set -g clock-mode-colour "#CD277B"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#FFFFFF,fg=#9D878C"
setw -g window-status-current-style "bg=#ECE2E4,fg=#271C1E,bold"
setw -g window-status-format " #I #W#[fg=#A5313A]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#CD277B]#I#[fg=default] #W#[fg=#A5313A]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#CD277B,fg=#FFF8F9,bold] #S #[default] "
set -g status-right "#[fg=#9D878C]%Y-%m-%d #[fg=#CD277B]%H:%M "
