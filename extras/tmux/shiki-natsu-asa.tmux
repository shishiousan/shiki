# Shiki theme for tmux: Shiki Natsu Asa — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#EFFCF5,fg=#515E57"
set -g message-style "bg=#D0DFD7,fg=#2F3B35"
set -g message-command-style "bg=#D0DFD7,fg=#2F3B35"
set -g mode-style "bg=#BCD8DE,fg=#2F3B35"
set -g pane-border-style "fg=#B1C1B8"
set -g pane-active-border-style "fg=#0075A4"
set -g display-panes-active-colour "#0075A4"
set -g display-panes-colour "#758C7F"
set -g clock-mode-colour "#0075A4"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#EFFCF5,fg=#758C7F"
setw -g window-status-current-style "bg=#D0DFD7,fg=#2F3B35,bold"
setw -g window-status-format " #I #W#[fg=#AF4051]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#0075A4]#I#[fg=default] #W#[fg=#AF4051]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#0075A4,fg=#E8F4ED,bold] #S #[default] "
set -g status-right "#[fg=#758C7F]%Y-%m-%d #[fg=#0075A4]%H:%M "
