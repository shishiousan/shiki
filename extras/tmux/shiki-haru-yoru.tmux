# Shiki theme for tmux: Shiki Haru Yoru — https://github.com/shishiousan/shiki
# Usage: add source-file ~/path/to/this/file to tmux.conf

set -g status-style "bg=#0F0A17,fg=#94909B"
set -g message-style "bg=#241E2F,fg=#D9D5E1"
set -g message-command-style "bg=#241E2F,fg=#D9D5E1"
set -g mode-style "bg=#4C3447,fg=#D9D5E1"
set -g pane-border-style "fg=#3C3549"
set -g pane-active-border-style "fg=#F9A2CB"
set -g display-panes-active-colour "#F9A2CB"
set -g display-panes-colour "#706B7B"
set -g clock-mode-colour "#F9A2CB"
setw -g window-status-activity-style none
setw -g window-status-style "bg=#0F0A17,fg=#706B7B"
setw -g window-status-current-style "bg=#241E2F,fg=#D9D5E1,bold"
setw -g window-status-format " #I #W#[fg=#ED7E8B]#{?window_flags,#{window_flags}, }#[fg=default] "
setw -g window-status-current-format " #[fg=#F9A2CB]#I#[fg=default] #W#[fg=#ED7E8B]#{?window_flags,#{window_flags}, }#[fg=default] "
set -g status-left "#[bg=#F9A2CB,fg=#15101C,bold] #S #[default] "
set -g status-right "#[fg=#706B7B]%Y-%m-%d #[fg=#F9A2CB]%H:%M "
