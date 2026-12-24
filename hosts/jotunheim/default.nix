{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:

# rebuild with: nixos-rebuild --flake .#jotunheim
{
  imports = [
    ./hardware-configuration.nix
    ../../modules
  ];

  time.timeZone = lib.mkForce "America/New_York";

  system.stateVersion = "23.11";

  nixpkgs.hostPlatform = "x86_64-linux";

  hardware.graphics.enable32Bit = true;

  networking.hostName = "jotunheim";

  programs.jerrito.enable = true;

  networking.firewall = {
    allowedTCPPorts = [ 2234 ];
    allowedUDPPorts = [2234 ];
  };

  frogix = {
    enable = true;
    user = "loki";

    # system: core + networking + shell only
    boot.enable = true;
    nix.enable = true;
    networkd.enable = true;
    users.enable = true;
    shell.enable = true;
    core.enable = true;
    display.enable = true;

    services.enable = false;
    packages.enable = false;
    nvidia.enable = true;
    steam.enable = true;
    wine.enable = true;
    gaming.enable = true;
    musicMaking.enable = false;
    romm.enable = false;
    sops.enable = false;
    torbox.enable = false;
    "torbox-music-sync".enable = false;
    "xodus-nexus".enable = false;
    "emeet-linux".enable = false;

    users.extraGroups = [
      "wheel"
      "input"
      "audio"
      "gamemode"
    ];
  };

  users.users.${config.frogix.user}.initialPassword = "demo";
  users.users.root.initialPassword = "toor";

  home-manager.users.loki = {
    frogix.home.stateVersion = "23.11";
    frogix.screens = {
      main = "DP-2";
      left = "DP-1";
      autoLayout.widths = {
        left = 1920;
        main = 1920;
      };
    };
    frogix.niri.enable = true;
    frogix.pywal.enable = true;
    frogix.vitrina.enable = true;
    frogix.sunshine.enable = false;
    frogix.audio.enable = true;
    frogix.emacs.enable = true;
    frogix.qutebrowser.enable = true;
    frogix.hermes.enable = false;
    frogix.iamb.enable = false;
    frogix.rofi.enable = true;
    frogix.vesktop.enable = true;
    frogix.beets.enable = false;
    frogix.desktop.enable = true;
    frogix.gtk.enable = true;
    wayland.windowManager.niri.settings = {
      input = {
        keyboard = {
          xkb = {
            layout = "us";
            variant = "intl";
          };
        };
      };
    };
  };

  #loki packages, not derived from frogix
  
  environment.systemPackages = with pkgs; [
    firefox
    grayjay
    mpv
    krita
    aseprite
    pixelorama
    tauon
    nicotine-plus
    stremio-linux-shell
    jellyfin-web
    tailscale
    fastfetch
    logmein-hamachi
    xarchiver
    blender
    cura-appimage
    parsec-bin
    lmms
    makemkv
    handbrake
    openvpn
    syncplay
    pywalfox-native
    blockbench
    libreoffice
    ncdu # terminal disk usage analyzer
    supertuxkart
    vital
    vlc

    inputs.freebuff.packages.${pkgs.system}.default
    inputs.recompLauncher.packages.${pkgs.stdenv.hostPlatform.system}.default

  ];

  # Steam's compat tool option installs the steamcompattool output instead
  programs.steam.extraCompatPackages = [ pkgs.proton-ge-bin ];

  services.tailscale.enable = true;
  services.logmein-hamachi.enable = true;
  #  services.openvpn.servers = {
  #   homeVPN = {
  #    config = "/home/loki/Documents/Ovpn/homeVPN.conf ";
  #    updateResolvConf = true;
  #  };
  #};

  nixpkgs.config.permittedInsecurePackages = [
    "qutebrowser-3.7.0"
  ];
}
