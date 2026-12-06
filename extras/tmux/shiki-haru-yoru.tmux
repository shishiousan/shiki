# Shiki theme for tmux: Shiki Haru Yoru — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#110A16,fg=#959099"
set -g message-style "bg=#271D2D,fg=#DBD5DF"
set -g message-command-style "bg=#271D2D,fg=#DBD5DF"
set -g mode-style "bg=#473647,fg=#DBD5DF"
set -g pane-border-style "fg=#3F3447"
set -g pane-active-border-style "fg=#E0B0CF"
set -g display-panes-active-colour "#E0B0CF"
set -g display-panes-colour "#726A79"
set -g clock-mode-colour "#E0B0CF"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#110A16,fg=#726A79"
setw -g window-status-current-style "bg=#271D2D,fg=#DBD5DF,bold"
setw -g window-status-format " #I #W#[fg=#D88D8E]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#E0B0CF]#I#[fg=default] #W#[fg=#D88D8E]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#E0B0CF,fg=#160F1B,bold] #S #[default] "
set -g status-right "#[fg=#726A79]%Y-%m-%d #[fg=#E0B0CF]%H:%M "
