# Shiki theme for tmux: Shiki Fuyu Hiru — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#FFFFFF,fg=#59626B"
set -g message-style "bg=#E0E5EB,fg=#192028"
set -g message-command-style "bg=#E0E5EB,fg=#192028"
set -g mode-style "bg=#C8DDE1,fg=#192028"
set -g pane-border-style "fg=#C1C6CC"
set -g pane-active-border-style "fg=#00787D"
set -g display-panes-active-colour "#00787D"
set -g display-panes-colour "#808E9E"
set -g clock-mode-colour "#00787D"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#FFFFFF,fg=#808E9E"
setw -g window-status-current-style "bg=#E0E5EB,fg=#192028,bold"
setw -g window-status-format " #I #W#[fg=#A1363A]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#00787D]#I#[fg=default] #W#[fg=#A1363A]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#00787D,fg=#F7FBFF,bold] #S #[default] "
set -g status-right "#[fg=#808E9E]%Y-%m-%d #[fg=#00787D]%H:%M "
