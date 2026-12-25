{ config, pkgs, vars, ... }:
{
  ########### Brave #############
  programs.chromium = {
    enable = true;
    homepageLocation = "${vars.misc.browserHomepage}";
    #https://discourse.nixos.org/t/is-there-a-way-to-force-disable-private-window-with-tor-from-brave-at-installation-time/74920
    #extensions = [
    #  "nngceckbapebfimnlniiiahkandclblb" # Bitwarden
    #];
    extraOpts = {
      "RestoreOnStartup" = 1; # 1 = Load a specific URL
      "RestoreOnStartupURLs" = [ "${vars.misc.browserHomepage}" ];
      "NewTabPageLocation" = "${vars.misc.browserHomepage}"; # Specific to new tabs
      #https://support.brave.app/hc/en-us/articles/360039248271-Group-Policy
      "TorDisabled" = true;
      "BraveRewardsDisabled" = true;
      "BraveWalletDisabled" = true;
      "BraveVPNDisabled" = true;
      "BraveAIChatEnabled" = false;
      "BraveNewsDisabled" = true;
      "BraveTalkDisabled" = true;
      "BraveWebDiscoveryEnabled" = false;
    };
  };
  home-manager.users."${vars.user.name}" = {
    programs.chromium = {
      enable = true;
      package = pkgs.brave;
      commandLineArgs = [
        #enable vulkan etc.
        "--enable-features=AcceleratedVideoEncoder,VaapiOnNvidiaGPUs"
        #"--enable-features=AcceleratedVideoEncoder,VaapiOnNvidiaGPUs,Vulkan,DefaultANGLEVulkan,VulkanFromANGLE"
        #"--enable-features=VaapiVideoDecoder,PlatformHEVCDecoderSupport"
        "--ignore-gpu-blocklist" #webgpu interop
        "--enable-zero-copy"
      ];
    };
  };
  #environment.systemPackages = with pkgs; [
  #  brave
  #];
  #self: super: {
  #  brave = super.brave.overrideAttrs (oldAttrs: {
  #    #enable vulkan etc.
  #    "--enable-features=AcceleratedVideoEncoder,VaapiOnNvidiaGPUs"
  #    #"--enable-features=AcceleratedVideoEncoder,VaapiOnNvidiaGPUs,Vulkan,DefaultANGLEVulkan,VulkanFromANGLE"
  #    #"--enable-features=VaapiVideoDecoder,PlatformHEVCDecoderSupport"
  #    "--ignore-gpu-blocklist" #webgpu interop
  #    "--enable-zero-copy"
  #  });
  #}
  ########### Brave #############

  ########### Firefox ############
  #https://wiki.nixos.org/wiki/Firefox/en
  environment.sessionVariables.MOZ_USE_XINPUT2 = "1"; #Enable xinput2 to improve touchscreen support and enable additional touchpad gestures and smooth scrolling.
  programs.firefox = {
    enable = true;
    languagePacks = [ "en-US" ];

    preferences = {
      "privacy.resistFingerprinting"  = true;
    };

    policies = {
      DisableTelemetry = true;
    };
  };
  ########### Firefox ############
}
