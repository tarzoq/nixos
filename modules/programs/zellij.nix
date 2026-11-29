{ config, pkgs, vars, ... }:
{
  #https://wiki.nixos.org/wiki/Zellij
  home-manager.users."${vars.user.name}" = { config, ... }: {
    programs.zellij.enable = true;

    programs.bash.shellAliases = {
      z = "zellij";
    };

    xdg.configFile."zellij" = {
      source = config.lib.file.mkOutOfStoreSymlink "${vars.user.home}/nixos/config/zellij";
      recursive = true;
    };
  };
}
