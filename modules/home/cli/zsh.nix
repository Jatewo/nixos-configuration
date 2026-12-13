{
  pkgs,
  config,
  lib,
  ...
}: let
  cfg = config.custom.cli.zsh;
in {
  options.custom.cli.zsh = {
    enable = lib.mkEnableOption "Zsh";
  };

  config = lib.mkIf cfg.enable {
    programs.zsh = {
      enable = true;
      initContent = ''
        bindkey '\e[1;5D' backward-word
        bindkey '\e[1;5C' forward-word
        bindkey '^H' backward-kill-word
      '';
    };

    programs.starship = {
      enable = true;
      enableZshIntegration = true;
      settings = {
        add_newline = false;
        format = "$directory$git_branch$git_status$character";

        directory = {
          style = "bold blue";
          truncation_length = 3;
        };
        git_branch = {
          symbol = " ";
          style = "bold purple";
        };
        git_status.style = "bold yellow";
        character = {
          success_symbol = "[❯](bold green)";
          error_symbol = "[❯](bold red)";
        };
      };
    };

    home.packages = with pkgs; [
      fastfetch
    ];

    programs.eza = {
      enable = true;
      enableZshIntegration = true;
      icons = "auto";
      git = true;
    };
  };
}
