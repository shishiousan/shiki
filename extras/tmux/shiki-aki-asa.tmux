# Shiki theme for tmux: Shiki Aki Asa — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#FFF7EF,fg=#62584F"
set -g message-style "bg=#E5D8CC,fg=#3F362D"
set -g message-command-style "bg=#E5D8CC,fg=#3F362D"
set -g mode-style "bg=#E9CABE,fg=#3F362D"
set -g pane-border-style "fg=#C7BAAD"
set -g pane-active-border-style "fg=#A84C3E"
set -g display-panes-active-colour "#A84C3E"
set -g display-panes-colour "#948372"
set -g clock-mode-colour "#A84C3E"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#FFF7EF,fg=#948372"
setw -g window-status-current-style "bg=#E5D8CC,fg=#3F362D,bold"
setw -g window-status-format " #I #W#[fg=#A84C3E]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#A84C3E]#I#[fg=default] #W#[fg=#A84C3E]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#A84C3E,fg=#F8EEE5,bold] #S #[default] "
set -g status-right "#[fg=#948372]%Y-%m-%d #[fg=#A84C3E]%H:%M "
