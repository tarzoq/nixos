{ config, pkgs, vars, ... }:
{
  environment.systemPackages = with pkgs; [
    puddletag #mp3tag but better?
  ];

  home-manager.users."${vars.user.name}" = { config, ... }: {
    home.packages = [
      (pkgs.puddletag.overrideAttrs (oldAttrs: { #start puddletag with env xcb (solve issue with drag and drop windows)
        postFixup = (oldAttrs.postFixup or "") + ''
          substituteInPlace $out/share/applications/puddletag.desktop \
            --replace-fail 'Exec=puddletag %F' 'Exec=env QT_QPA_PLATFORM=xcb puddletag'
        '';
      }))
    ];

    xdg.configFile."puddletag" = {
      source = config.lib.file.mkOutOfStoreSymlink "${vars.user.home}/nixos/config/misc/puddletag";
      recursive = true;
    };
  };
}
