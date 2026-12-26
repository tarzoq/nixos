{ config, pkgs, lib, vars, ... }:
#to define keymaps from other .nix-file, look at vopono.nix
let
  bLeftMenu = menu: let
    configFile = pkgs.writeText "${vars.user.home}/.config/wlr-which-key/bleft.yaml"
      (lib.generators.toYAML {} {
        anchor = "bottom-left";
        inherit menu;
      });
  in
    pkgs.writeShellScriptBin "bLeftMenu" ''
      exec ${lib.getExe pkgs.wlr-which-key} ${configFile}
    '';
  centerMenu = menu: let
    configFile = pkgs.writeText "${vars.user.home}/.config/wlr-which-key/center.yaml"
      (lib.generators.toYAML {} {
        anchor = "center";
        inherit menu;
      });
  in
    pkgs.writeShellScriptBin "centerMenu" ''
      exec ${lib.getExe pkgs.wlr-which-key} ${configFile}
    '';

  #######################################################
  LMETA = "Super+Mod5";
  MOD = "Mod";
in {
  options.myMenu = {
    rawBlocks = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [];
    };
    helpers = lib.mkOption {
      type = lib.types.attrs;
      default = { inherit LMETA MOD bLeftMenu centerMenu pkgs lib; };
    };
  };

  config = {
    modules.niri.imports = "include \"wlr-which-key.hm.kdl\"";
    home-manager.users."${vars.user.name}" = {
      home.file."nixos/config/niri/wlr-which-key.hm.kdl".text = lib.mkForce ''
        binds {
	  ${lib.concatStringsSep "\n" config.myMenu.rawBlocks}

          ${LMETA}+X { spawn-sh "${lib.getExe (bLeftMenu {
            "r" = {
              desc = "OBS Studio";
              cmd = "obs";
            };
            "p" = {
              desc = "Paint (drawy)";
              cmd = "drawy";
            };
            "c" = {
              desc = "Camera (cheese)";
              cmd = "cheese";
            };
            "d" = {
              desc = "Disk Management (gparted)";
              cmd = "gparted-sudo";
            };
            "h" = {
              desc = "Firmware Manager (gnome-firmware)";
              cmd = "gnome-firmware";
            };
            "w" = {
              desc = "Disk Space Visualizer (qdirstat)";
              cmd = "qdirstat";
            };
            "m" = {
              desc = "Open URL from Clipboard (mpv)";
              cmd = "mpv $(wl-paste | tr -d '\n') || notify-send 'mpv' 'Something went wrong...'";
            };
            "t" = {
              desc = "Join meeting URL from Clipboard (teams-for-linux)";
              cmd = "teams-for-linux $(wl-paste | tr -d '\n' | sed 's/^https:\\/\\//msteams:\\/\\//g') || notify-send 'teams-for-linux' 'Something went wrong...'"; # replace https:// with msteams://
            };
            "n" = {
              desc = "Shutdown Options";
              submenu = {
                "l" = {
                  desc = "Log out";
                  cmd = "niri msg action quit";
                };
                "ö" = {
                  desc = "Suspend";
                  cmd = "systemctl suspend";
                };
                "v" = {
                  desc = "Hibernate";
                  cmd = "systemctl hibernate";
                };
                "a" = {
                  desc = "Shutdown";
                  cmd = "poweroff";
                };
                "s" = {
                  desc = "Restart";
                  cmd = "reboot";
                };
              };
            };
          })}"; }
          ${MOD}+Y { spawn-sh "${lib.getExe (centerMenu {
            "y" = {
              desc = "nixos-unstable (GitHub Branch";
              cmd = "xdg-open https://github.com/NixOS/nixpkgs/tree/nixos-unstable";
            };
            "w" = {
              desc = "Wiki (NixOS)";
              cmd = "xdg-open https://search.nixos.org/packages";
            };
            "p" = {
              desc = "Packages (NixOS)";
              cmd = "xdg-open https://search.nixos.org/packages";
            };
            "o" = {
              desc = "Options (NixOS)";
              cmd = "xdg-open https://search.nixos.org/options";
            };
            "f" = {
              desc = "3rd-party Flakes (NixOS)";
              cmd = "xdg-open https://search.nixos.org/flakes";
            };
            "n" = {
              desc = "Functions (Noggle)";
              cmd = "xdg-open https://noogle.dev";
            };
            "g" = {
              desc = "My GitHub (NixOS)";
              cmd = "xdg-open https://github.com/tarzoq/nixos";
            };
          })}"; }
        }
      '';
    };
  };
}
