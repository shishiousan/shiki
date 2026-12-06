# Shiki theme for tmux: Shiki Haru Asa — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#FFF6F5,fg=#665755"
set -g message-style "bg=#EAD5D3,fg=#423433"
set -g message-command-style "bg=#EAD5D3,fg=#423433"
set -g mode-style "bg=#E5CBD1,fg=#423433"
set -g pane-border-style "fg=#CCB6B4"
set -g pane-active-border-style "fg=#925C7B"
set -g display-panes-active-colour "#925C7B"
set -g display-panes-colour "#997F7D"
set -g clock-mode-colour "#925C7B"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#FFF6F5,fg=#997F7D"
setw -g window-status-current-style "bg=#EAD5D3,fg=#423433,bold"
setw -g window-status-format " #I #W#[fg=#A25049]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#925C7B]#I#[fg=default] #W#[fg=#A25049]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#925C7B,fg=#FCECEA,bold] #S #[default] "
set -g status-right "#[fg=#997F7D]%Y-%m-%d #[fg=#925C7B]%H:%M "
