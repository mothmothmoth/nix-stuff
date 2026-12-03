{ config, lib, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./configuration.nix
    ../../modules/desktop.nix
    ../../modules/gaming.nix
  ];

  networking.hostName = "thinkpad";

  home-manager.users.jesse.imports = [
    ../../home/desktop.nix
    ../../home/programs.nix
  ];
}
