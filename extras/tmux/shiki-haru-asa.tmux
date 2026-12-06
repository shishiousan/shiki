# Shiki theme for tmux: Shiki Haru Asa — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#FFF6F7,fg=#665758"
set -g message-style "bg=#E9D5D7,fg=#423435"
set -g message-command-style "bg=#E9D5D7,fg=#423435"
set -g mode-style "bg=#F8C4D3,fg=#423435"
set -g pane-border-style "fg=#CBB6B8"
set -g pane-active-border-style "fg=#D0137A"
set -g display-panes-active-colour "#D0137A"
set -g display-panes-colour "#997F82"
set -g clock-mode-colour "#D0137A"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#FFF6F7,fg=#997F82"
setw -g window-status-current-style "bg=#E9D5D7,fg=#423435,bold"
setw -g window-status-format " #I #W#[fg=#B73841]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#D0137A]#I#[fg=default] #W#[fg=#B73841]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#D0137A,fg=#FCECED,bold] #S #[default] "
set -g status-right "#[fg=#997F82]%Y-%m-%d #[fg=#D0137A]%H:%M "
