# Shiki theme for tmux: Shiki Fuyu Yuu — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#221828,fg=#A69CAF"
set -g message-style "bg=#392D42,fg=#E4D9ED"
set -g message-command-style "bg=#392D42,fg=#E4D9ED"
set -g mode-style "bg=#404953,fg=#E4D9ED"
set -g pane-border-style "fg=#53455D"
set -g pane-active-border-style "fg=#7FC7BD"
set -g display-panes-active-colour "#7FC7BD"
set -g display-panes-colour "#83728F"
set -g clock-mode-colour "#7FC7BD"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#221828,fg=#83728F"
setw -g window-status-current-style "bg=#392D42,fg=#E4D9ED,bold"
setw -g window-status-format " #I #W#[fg=#F48276]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#7FC7BD]#I#[fg=default] #W#[fg=#F48276]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#7FC7BD,fg=#271F2E,bold] #S #[default] "
set -g status-right "#[fg=#83728F]%Y-%m-%d #[fg=#7FC7BD]%H:%M "
