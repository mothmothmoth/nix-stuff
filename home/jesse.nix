{ config, pkgs, lib, ... }:

{
  config = {
    home.username = "jesse";
    home.homeDirectory = "/home/jesse";
    home.stateVersion = "26.11"; # DONT CHANGE

    programs = {
      home-manager.enable = true; # well yeah of course?
      fish.enable = true;
    };

    home.packages = with pkgs; [
      fastfetch
    ];
  };
}
