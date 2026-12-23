{ config, lib, pkgs, ... }:
{
  #environment.sessionVariables.XDG_CURRENT_DESKTOP = "niri";
  #environment.sessionVariables.QT_QPA_PLATFORMTHEME "kde";

  programs.niri = {
   enable = true;
  };

  programs.hyprlock.enable = true;
  security.pam.services.hyprlock = {};

  environment.systemPackages = with pkgs; [
    alacritty #ICE, standard term by niri
    #mako #needed for niri config notifications
    xwayland-satellite
    #xdg-desktop-portal-gtk #troubleshoot audacity gtk scaling issue
    wl-mirror
    nirimon #tuigraphically configure monitor layouts and resolutions
  ];
}
