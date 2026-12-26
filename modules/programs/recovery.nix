{ config, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    ddrescue
    dislocker #decrypt bitlocker volumes, FUSE-mounted
    libbde #bdeinfo (BitLocker Drive Encryption library)
    testdisk-qt #photorec and test, perhaps even better than Recuva? (qphotorec for GUI)
    smartmontools #smartctl etc.
    qdirstat #gui disk usage analyzer, similar to Wiztree
    qdiskinfo #disk health visualizer/CrystalDiskInfo alternative
    ####### gparted needs sudo #########
    gparted-full
    (writeShellScriptBin "gparted-sudo" ''
      exec sudo -AE \
        ${gparted}/bin/gparted
    '')
    (pkgs.makeDesktopItem {
      name = "gparted-sudo";
      desktopName = "GParted (root)";
      exec = "gparted-sudo";
      icon = "gparted";
      categories = [ "System" ];
    })
    ####### gparted needs sudo #########
    ####### gmsmartcontrol-root doesn't work properly (can't find $DISPLAY) #########
    gsmartcontrol #SMART disk health inspection
    (writeShellScriptBin "gsmartcontrol-sudo" ''
      exec sudo -AE \
        ${gsmartcontrol}/bin/gsmartcontrol
    '')
    (pkgs.makeDesktopItem {
      name = "gsmartcontrol-sudo";
      desktopName = "GSmartControl (root)";
      exec = "gsmartcontrol-sudo";
      icon = "gsmartcontrol";
      categories = [ "System" ];
    })
    ####### gmsmartcontrol-root doesn't work properly (can't find $DISPLAY) #########
  ];
}
