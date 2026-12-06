# Shiki theme for tmux: Shiki Fuyu Asa — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#F6F8FF,fg=#575B67"
set -g message-style "bg=#D6DAE7,fg=#343843"
set -g message-command-style "bg=#D6DAE7,fg=#343843"
set -g mode-style "bg=#C6D4DC,fg=#343843"
set -g pane-border-style "fg=#B7BCC9"
set -g pane-active-border-style "fg=#467579"
set -g display-panes-active-colour "#467579"
set -g display-panes-colour "#7F859A"
set -g clock-mode-colour "#467579"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#F6F8FF,fg=#7F859A"
setw -g window-status-current-style "bg=#D6DAE7,fg=#343843,bold"
setw -g window-status-format " #I #W#[fg=#BE2D35]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#467579]#I#[fg=default] #W#[fg=#BE2D35]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#467579,fg=#ECF0FA,bold] #S #[default] "
set -g status-right "#[fg=#7F859A]%Y-%m-%d #[fg=#467579]%H:%M "
