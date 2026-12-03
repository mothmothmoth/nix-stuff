{ lib, pkgs, ... }:

{
  hardware = {
    graphics.enable = true;
    bluetooth.enable = true;
  };

  programs = {
    driftwm.enable = true;
    luciole.enable = true;

    noctalia = {
      enable = true;
      recommendedServices.enable = true;
    };
  };

  services = {
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };

    displayManager.noctalia-greeter = {
      enable = true;
      settings = {
        appearance = {
          scheme = "Dracula";
          mode = "dark";
        };
      };
    };
  };

  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-wlr
      pkgs.xdg-desktop-portal-gtk
      pkgs.xdg-desktop-portal-umbriel
    ];
  };

  fonts.packages = with pkgs; [
    dejavu_fonts
  ];
}
