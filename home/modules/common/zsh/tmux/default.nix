{
  lib,
  pkgs,
  config,
  ...
}: let
  copy =
    if pkgs.stdenv.hostPlatform.isDarwin
    then "pbcopy"
    else if config.wayland.windowManager.hyprland.enable
    then "wl-copy"
    else "";
in {
  options = {
    tmux.enable =
      lib.mkEnableOption "tmux";
  };

  config = lib.mkIf config.tmux.enable {
    home.packages = lib.optionals config.wayland.windowManager.hyprland.enable [
      pkgs.wl-clipboard
    ];

    programs.zsh.prezto.tmux.autoStartRemote = true;

    programs.tmux = {
      enable = true;
      shortcut = "space";
      keyMode = "vi";
      disableConfirmationPrompt = true;
      terminal = "xterm-256color";
      newSession = true;
      plugins = with pkgs; [
        tmuxPlugins.copy-toolkit
      ];
      extraConfig = ''
        set -g set-clipboard on

        vim_pattern='(\S+/)?g?\.?(view|l?n?vim?x?|fzf)(diff)?(-wrapped)?'
        is_vim="ps -o state= -o comm= -t '#{pane_tty}' \
            | grep -iqE '^[^TXZ ]+ +$vim_pattern$'"
        bind-key -n 'C-h' if-shell "$is_vim" 'send-keys C-h'  'select-pane -L'
        bind-key -n 'C-j' if-shell "$is_vim" 'send-keys C-j'  'select-pane -D'
        bind-key -n 'C-k' if-shell "$is_vim" 'send-keys C-k'  'select-pane -U'
        bind-key -n 'C-l' if-shell "$is_vim" 'send-keys C-l'  'select-pane -R'
        tmux_version='$(tmux -V | sed -En "s/^tmux ([0-9]+(.[0-9]+)?).*/\1/p")'
        if-shell -b '[ "$(echo "$tmux_version < 3.0" | bc)" = 1 ]' \
            "bind-key -n 'C-\\' if-shell \"$is_vim\" 'send-keys C-\\'  'select-pane -l'"
        if-shell -b '[ "$(echo "$tmux_version >= 3.0" | bc)" = 1 ]' \
            "bind-key -n 'C-\\' if-shell \"$is_vim\" 'send-keys C-\\\\'  'select-pane -l'"

        bind-key -T copy-mode-vi 'C-h' select-pane -L
        bind-key -T copy-mode-vi 'C-j' select-pane -D
        bind-key -T copy-mode-vi 'C-k' select-pane -U
        bind-key -T copy-mode-vi 'C-l' select-pane -R
        bind-key -T copy-mode-vi 'C-\' select-pane -l

        bind y copy-mode
        bind-key -n C-y run-shell -b "${pkgs.python3}/bin/python3 ${pkgs.tmuxPlugins.copy-toolkit}/share/tmux-plugins/copy-toolkit/copytk.py quickcopy"
        bind-key -n C-s run-shell -b "${pkgs.python3}/bin/python3 ${pkgs.tmuxPlugins.copy-toolkit}/share/tmux-plugins/copy-toolkit/copytk.py easycopy --search-nkeys 1"
        set -g @copytk-copy-command "${copy}"


        bind-key -T copy-mode-vi v send-keys -X begin-selection
        bind-key -T copy-mode-vi y send-keys -X copy-pipe-and-cancel "${copy}"

        bind r source-file ~/.config/tmux/tmux.conf \; display-message "Config reloaded"

        bind -r v split-window -h -c "#{pane_current_path}"
        bind -r s split-window -v -c "#{pane_current_path}"

        # rezising panes with prefix and hjkl repeatable
        bind -r h resize-pane -L 5
        bind -r j resize-pane -D 5
        bind -r k resize-pane -U 5
        bind -r l resize-pane -R 5

        # moving panes with prefix and HJKL repeatable
        bind -r H swap-pane -t '{left-of}'
        bind -r J swap-pane -t '{down-of}'
        bind -r K swap-pane -t '{up-of}'
        bind -r L swap-pane -t '{right-of}'

        bind -r q kill-pane
        bind -r Q kill-window
        # Ensure tmux uses 256 colors
        set -g default-terminal "xterm-256color"
        # Enable True Color support
        set -ag terminal-overrides ",$TERM:Tc"
        set -as terminal-features ',*:sync'

        set -sg escape-time 0
        set -g assume-paste-time 0

        set-option -g base-index 1

        set -g history-limit 10000

        set-option -g status-position top
        set-option -g status-style bg=#232136,fg=#e0def4
        set-option -g status-right "[#H] "
        set-option -g status-left "[#S] [#W]"

        #unbinds
        # Prefix + pane splitting
        unbind '"'
        unbind %
        # Prefix + pane resizing
        unbind Up
        unbind Down
        unbind Left
        unbind Right
        # Prefix + pane/window movement
        unbind '{'
        unbind '}'
        # Prefix + kill pane/window
        unbind x
        unbind &
      '';
    };
  };
}
