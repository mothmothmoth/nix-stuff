{ inputs, config, pkgs, lib, ... }:

{
  imports = [
    inputs.driftwm.homeModules.default
    inputs.noctalia.homeModules.default
  ];

  options.wayland.windowManager.driftwm.systemd.variables = lib.mkOption { # way-display doesnt work with driftwm?
    type = lib.types.listOf lib.types.str;
    default = [ ];
  };

  config = {
    home.username = "jesse";
    home.homeDirectory = "/home/jesse";
    home.stateVersion = "26.11"; # DONT CHANGE

    wayland.windowManager.driftwm = {
      enable = true;
      settings = {
        decorations = {
          bg_color = "#282a36";
          fg_color = "#f8f8f2";
          border_width = 2;
          border_color = "#44475a";
          border_color_focused = "#bd93f9";
          title_bar_height = 28;
          font = "DejaVu Sans";
          font_size = 11;
          font_weight = "medium";
          title_align = "center";
        };

        background = {
          type = "wallpaper";
          path = "${inputs.self}/wallpapers/HMOmABVWwAA6GUn.png";
        };

        session = {
          suspend_on_close = false;
          restore_windows = false;
        };

        keybindings = {
          "XF86MonBrightnessUp" = "spawn noctalia msg brightness-up";
          "XF86MonBrightnessDown" = "spawn noctalia msg brightness-down";
          "Print" = "spawn noctalia msg screenshot-region";
          "ctrl+Print" = "spawn noctalia msg screenshot-fullscreen all";
          "super" = "spawn noctalia msg panel-toggle launcher";
          "mod+shift+r" = "reload-config";
        };
      };
    };

    xdg.dataFile."noctalia/plugins/driftzoom".source = "${inputs.self}/home/noctalia-plugins/driftzoom";

    xdg.portal = {
      enable = true;
      config.common = {
        default = [ "wlr" "gtk" ];
        "org.freedesktop.impl.portal.FileChooser" = [ "umbriel" ];
      };
    };

    programs = {
      home-manager.enable = true; # well yeah of course?
      fish.enable = true;

      noctalia = {
        enable = true;
        systemd.enable = true;
        settings = lib.recursiveUpdate (builtins.fromTOML (builtins.readFile ./noctalia.toml)) {
        widget.driftzoom.type = "jesse/driftzoom:zoom";
        };
      };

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
      fastfetch
      pinta
    ];
  };
}
