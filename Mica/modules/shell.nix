{ lib, pkgs, ... }:

{
  users.users.heartblin.shell = pkgs.fish;
  programs = {
    fish = {
      enable = true;
      useBabelfish = true;
      shellAliases.ls = "${lib.getExe pkgs.eza} -l --icons --git";
      interactiveShellInit = ''
        set -g fish_greeting
        if fish_is_root_user
          set -gx PROMPT_CHAR '#'
        else
          set -gx PROMPT_CHAR '$'
        end
      '';
    };

    zoxide = {
      enable = true;
      flags = [ "--cmd cd" ];
    };

    starship = {
      enable = true;
      settings = {
        format = "$username@$hostname:$directory\${env_var.PROMPT_CHAR}";
        add_newline = false;
        username = {
          show_always = true;
          format = "$user";
        };

        hostname = {
          ssh_only = false;
          format = "$hostname";
        };

        directory = {
          format = "[$path]($style)";
          truncation_length = 255;
          truncate_to_repo = false;
          style = "white";
        };

        env_var.PROMPT_CHAR = {
          variable = "PROMPT_CHAR";
          format = "[$env_value]($style) ";
          style = "white";
        };
      };
    };
  };
}
