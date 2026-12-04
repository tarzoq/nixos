{ config, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    ddrescue
    dislocker #decrypt bitlocker volumes, FUSE-mounted
    libbde #bdeinfo (BitLocker Drive Encryption library)
    testdisk-qt #photorec and test, perhaps even better than Recuva? (qphotorec for GUI)
    gsmartcontrol #SMART disk health inspection
    (writeShellScriptBin "gsmartcontrol-pk" ''
      exec pkexec env \
        WAYLAND_DISPLAY="$WAYLAND_DISPLAY" \
        XDG_RUNTIME_DIR="$XDG_RUNTIME_DIR" \
        ${gsmartcontrol}/bin/gsmartcontrol "$@"
    '')
    (pkgs.makeDesktopItem {
      name = "gsmartcontrol-pk";
      desktopName = "GSmartControl (root)";
      exec = "gsmartcontrol-pk";
      icon = "gsmartcontrol";
      categories = [ "System" ];
    })
  ];
}
