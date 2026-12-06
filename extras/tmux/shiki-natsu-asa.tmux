# Shiki theme for tmux: Shiki Natsu Asa — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#EDFCF9,fg=#4F5E5B"
set -g message-style "bg=#CDDFDC,fg=#2D3B39"
set -g message-command-style "bg=#CDDFDC,fg=#2D3B39"
set -g mode-style "bg=#BFD6E6,fg=#2D3B39"
set -g pane-border-style "fg=#AEC1BD"
set -g pane-active-border-style "fg=#3D6EB7"
set -g display-panes-active-colour "#3D6EB7"
set -g display-panes-colour "#718C87"
set -g clock-mode-colour "#3D6EB7"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#EDFCF9,fg=#718C87"
setw -g window-status-current-style "bg=#CDDFDC,fg=#2D3B39,bold"
setw -g window-status-format " #I #W#[fg=#B04240]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#3D6EB7]#I#[fg=default] #W#[fg=#B04240]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#3D6EB7,fg=#E6F4F1,bold] #S #[default] "
set -g status-right "#[fg=#718C87]%Y-%m-%d #[fg=#3D6EB7]%H:%M "
