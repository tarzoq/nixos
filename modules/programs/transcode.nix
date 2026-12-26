{ config, pkgs, ... }:
{
  environment.systemPackages = with pkgs.stable; [
    handbrake
    makemkv
  ];
}
