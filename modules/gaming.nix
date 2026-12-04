{ lib, pkgs, ... }:

{
  boot = {
    kernelPackages = lib.mkForce pkgs.linuxPackages_cachyos;
  };

  chaotic = {
    nyx.cache.enable = true; # i dont want to build a kernel
    mesa-git.enable = true;

    # scx = {
    #   enable = true;
    #   scheduler = "scx_lavd";
    # };
  };

  systemd.tmpfiles.rules = [ "d /games-nvme 0755 jesse users -" ];

  programs = {
    gamemode.enable = true;
    gamescope.enable = true;

    steam = {
      enable = true;
      extraCompatPackages = with pkgs; [
        proton-cachyos-bin_edge
        proton-ge-bin
      ];
    };
  };

  hardware = {
    amdgpu.initrd.enable = true;
    graphics.enable32Bit = true;
  };
}
