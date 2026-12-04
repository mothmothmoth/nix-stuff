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
          path = "${./data/wallpapers/HMOmABVWwAA6GUn.png}";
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

    xdg.dataFile."noctalia/plugins/driftzoom".source = ./noctalia-plugins/driftzoom;

    xdg.portal = {
      enable = true;
      config.common = {
        default = [ "wlr" "gtk" ];
        "org.freedesktop.impl.portal.FileChooser" = [ "umbriel" ];
      };
    };

    programs = {
      noctalia = {
        enable = true;
        systemd.enable = true;
        settings = lib.recursiveUpdate (builtins.fromTOML (builtins.readFile ./data/noctalia.toml)) {
          widget.driftzoom.type = "jesse/driftzoom:zoom";
        };
      };
    };
  };
}
