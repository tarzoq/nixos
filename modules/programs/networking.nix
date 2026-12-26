{ config, pkgs, vars, ... }:
{
  programs.wireshark = {
    enable = true;
    package = pkgs.wireshark;
    usbmon.enable = true;
  };

  environment.systemPackages = with pkgs; [
    ####### needs net_cap admin to work #########
    (writeShellScriptBin "wireshark-sudo" ''
      exec sudo -AE \
        ${wireshark}/bin/wireshark
    '')
    (pkgs.makeDesktopItem {
      name = "wireshark-sudo";
      desktopName = "Wireshark (root)";
      exec = "wireshark-sudo";
      icon = "wireshark";
      categories = [ "System" ];
    })
    ####### needs net_cap admin to work #########
  ];
}
