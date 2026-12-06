# Shiki theme for tmux: Shiki Natsu Yoru — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#030F16,fg=#89949A"
set -g message-style "bg=#12242D,fg=#CDDAE0"
set -g message-command-style "bg=#12242D,fg=#CDDAE0"
set -g mode-style "bg=#183E51,fg=#CDDAE0"
set -g pane-border-style "fg=#283C46"
set -g pane-active-border-style "fg=#43BAFA"
set -g display-panes-active-colour "#43BAFA"
set -g display-panes-colour "#5E7079"
set -g clock-mode-colour "#43BAFA"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#030F16,fg=#5E7079"
setw -g window-status-current-style "bg=#12242D,fg=#CDDAE0,bold"
setw -g window-status-format " #I #W#[fg=#F17993]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#43BAFA]#I#[fg=default] #W#[fg=#F17993]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#43BAFA,fg=#08151B,bold] #S #[default] "
set -g status-right "#[fg=#5E7079]%Y-%m-%d #[fg=#43BAFA]%H:%M "
