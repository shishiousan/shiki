# Shiki theme for tmux: Shiki Natsu Hiru — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#FFFFFF,fg=#556367"
set -g message-style "bg=#DEE6E9,fg=#152225"
set -g message-command-style "bg=#DEE6E9,fg=#152225"
set -g mode-style "bg=#C7DBF2,fg=#152225"
set -g pane-border-style "fg=#BEC8CA"
set -g pane-active-border-style "fg=#2566C1"
set -g display-panes-active-colour "#2566C1"
set -g display-panes-colour "#799298"
set -g clock-mode-colour "#2566C1"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#FFFFFF,fg=#799298"
setw -g window-status-current-style "bg=#DEE6E9,fg=#152225,bold"
setw -g window-status-format " #I #W#[fg=#B01C28]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#2566C1]#I#[fg=default] #W#[fg=#B01C28]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#2566C1,fg=#F5FCFD,bold] #S #[default] "
set -g status-right "#[fg=#799298]%Y-%m-%d #[fg=#2566C1]%H:%M "
