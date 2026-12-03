{ config, pkgs, lib, ... }:

{
  config = {
    programs = {
      kitty = {
        enable = true;
        shellIntegration.enableFishIntegration = true;
        settings.shell = "fish";
        extraConfig = ''
          include themes/noctalia.conf
        '';
      };
    };

    home.packages = with pkgs; [
      firefox
      vesktop
      kdePackages.kate
      kdePackages.okular
      pinta
    ];
  };
}
