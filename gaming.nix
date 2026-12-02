{ lib, pkgs, ... }:

{
  boot = {
    kernelPackages = lib.mkForce pkgs.linuxPackages_cachyos;
    # kernelParams = [ "amd_pstate=active" ]; # may decrease battery?
  };

  chaotic = {
    nyx.cache.enable = true; # i dont want to build a kernel
    mesa-git.enable = true;

    # scx = {
    #   enable = true;
    #   scheduler = "scx_lavd";
    # };
  };

  programs = {
    gamemode.enable = true;
    gamescope.enable = true;

    steam = {
      enable = true;
      extraCompatPackages = [
        pkgs.proton-cachyos-bin_edge
        pkgs.proton-ge-bin
      ];
    };
  };

  hardware = {
    amdgpu.initrd.enable = true;

    graphics = {
      enable = true;
      enable32Bit = true;
    };
  };
}
