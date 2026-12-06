# Shiki theme for tmux: Shiki Aki Yuu — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#2D160F,fg=#B19A93"
set -g message-style "bg=#482A22,fg=#F1D8D0"
set -g message-command-style "bg=#482A22,fg=#F1D8D0"
set -g mode-style "bg=#60382D,fg=#F1D8D0"
set -g pane-border-style "fg=#644238"
set -g pane-active-border-style "fg=#EA8A70"
set -g display-panes-active-colour "#EA8A70"
set -g display-panes-colour "#936F66"
set -g clock-mode-colour "#EA8A70"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#2D160F,fg=#936F66"
setw -g window-status-current-style "bg=#482A22,fg=#F1D8D0,bold"
setw -g window-status-format " #I #W#[fg=#EA8A70]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#EA8A70]#I#[fg=default] #W#[fg=#EA8A70]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#EA8A70,fg=#321C16,bold] #S #[default] "
set -g status-right "#[fg=#936F66]%Y-%m-%d #[fg=#EA8A70]%H:%M "
