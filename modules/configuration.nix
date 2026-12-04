# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, inputs, pkgs, ... }:

{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "America/New_York";
  i18n.defaultLocale = "en_US.UTF-8";

  security.sudo.extraConfig = ''
    Defaults lecture = never
  '';

  users.mutableUsers = false;
  users.users.jesse = {
    isNormalUser = true;
    uid = 1000;
    hashedPasswordFile = "/persistent/secrets/jesse.hash";
    extraGroups = [ "wheel" "video" "render" "input" ];
  };

  programs = {
    fish.enable = true;

    nh = {
      enable = true;
      flake = "/home/jesse/nixos-config";

      clean = {
        enable = true;
        extraArgs = "--keep 5 --keep-since 7d";
      };
    };
  };

  services = {
    gvfs.enable = true;
    fstrim.enable = true;
    upower.enable = true;
  };

  nixpkgs.config.allowUnfree = true;
  environment.systemPackages = with pkgs; [
    git
    gh
    curl
    wget
  ];

  system.stateVersion = "26.05"; # dont change this!
}

