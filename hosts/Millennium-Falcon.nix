{ config, pkgs, ... }:
{
  imports =
    [
      ../common.nix
      ../modules/nvidia.nix
      ../modules/amdgpu.nix
      ../modules/secureboot.nix
      ../modules/wol.nix
      ../modules/programs/gaming.nix
      ../modules/programs/ai.nix
      ../modules/programs/transcode.nix
      ../modules/programs/recovery.nix
      ../config/misc/vopono.nix
      ../config/misc/webapps.nix
      ../config/misc/syncthing.nix
    ];
  modules.autostart.entries = ''
    steam
    flatpak run --branch=stable --arch=x86_64 --command=lutris --file-forwarding net.lutris.Lutris
    thunderbird
    discord
    spotify
  '';

  modules.nvidia.nvidiaBusId = "PCI:1@0:0:0";
  modules.nvidia.amdBusId = "PCI:16@0:0:0";

  modules.wol.card = "enp12s0";

  services.hardware.openrgb.motherboard = "amd";
}
