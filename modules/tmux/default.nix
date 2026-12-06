{ pkgs, ... }:
{
  programs.tmux = {
    enable = true;

    extraConfig = ''
      set -g default-shell ${pkgs.zsh}/bin/zsh
      source-file ${./tmux.conf}
    '';
  };
}
