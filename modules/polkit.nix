{ config, pkgs, ... }:
{
  #https://wiki.nixos.org/wiki/Polkit
  security.polkit.enable = true;

  environment.systemPackages = with pkgs; [
    polkit_gnome #supposed to be handled by noctalia, but haven't gotten it to work yet...
    openssh-askpass #sudo -AE
  ];

  environment.sessionVariables = {
    SUDO_ASKPASS = "${pkgs.openssh-askpass}/libexec/gtk-ssh-askpass";
  };
}
