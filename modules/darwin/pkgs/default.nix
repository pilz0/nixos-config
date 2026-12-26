{
  pkgs,
  pkgs-unstable,
  config,
  lib,
  inputs,
  ...
}:
let
  cfg = config.pilz.darwin.pkgs;
in
{
  imports = [
    inputs.nix-homebrew.darwinModules.nix-homebrew
  ];
  options.pilz.darwin.pkgs = {
    enable = lib.mkEnableOption "";
  };
  config = lib.mkIf cfg.enable {
    environment.systemPackages =
      (with pkgs; [
        ansible
        tmux
        vim
        fastfetch
        zsh
        nmap
        git
        btop
        wget
        rclone
        restic
        gtop
        freerdp
        killall
        picocom
        gnumake
        curl
        dig
        wireguard-tools
        colmena
        stats
        git-lfs
        openssl
        pwgen
        uv
        jq
        yq
        google-chrome
        openvpn
        dash
        nil
        nixd
        python314
        gh
        docker
        docker-compose
        colima
        metasploit
        postgresql_18
        #mitmproxy
        wireshark
        devenv
        androidenv.androidPkgs.ndk-bundle
        cargo-ndk
        rustc
        rustup
        xld
        zotero
        #firefox
        cyberduck
        comma
        android-tools
        tailscale
        gnupg
      ])
      ++ [
        inputs.agenix.packages.aarch64-darwin.default
        inputs.anodyne-api.packages.aarch64-darwin.default
        inputs.anodyne-chrp.packages.aarch64-darwin.default
        inputs.anodyne-molpic.packages.aarch64-darwin.default
        inputs.firefox.packages.aarch64-darwin.default
        # upstream vendorHash is stale
        (inputs.spank.packages.aarch64-darwin.default.overrideAttrs {
          vendorHash = "sha256-7kF9yM952tWcrRRqxAxpfo5430VHloCVCIIwLxw5Mqk=";
        })
        (pkgs.callPackage ../../../pkgs/crack.nix { })
      ]
      ++ (with pkgs-unstable; [
        caffeine
        direnv
        #istat-menus
        github-copilot-cli
        #daisydisk
        spotify
        antigravity-cli
        claude-code
        pi-coding-agent
        discord
        wireguard-ui
        codex
      ]);
    homebrew = {
      enable = true;
      taps = builtins.attrNames config.nix-homebrew.taps;
      masApps = {
        "ICE Buddy" = 1595947689;
        "BrightIntosh" = 6452471855;
        "Windows App" = 1295203466;
        "Wireguard" = 1451685025;
      };
      casks = [
        "intiface-central"
        "openvpn-connect"
        "eddie"
        "microsoft-teams"
        #"horos"
        "krishkrosh/apps/trackweight"
        "android-studio"
        # "mpv"
        "jellyfin-media-player"
      ];
    };
    nix-homebrew = {
      enable = true;
      enableRosetta = true;
      user = "pilz";
      taps = {
        "homebrew/homebrew-core" = inputs.homebrew-core;
        "homebrew/homebrew-cask" = inputs.homebrew-cask;
        "krishkrosh/homebrew-apps" = inputs.homebrew-apps;
      };
      mutableTaps = false;
      trust = {
        formulae = [ ];
        casks = [ ];
        commands = [ ];
        taps = [ ];
      };
    };
  };
}
