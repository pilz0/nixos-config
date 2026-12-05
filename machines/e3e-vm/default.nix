{
  config,
  pkgs,
  ...
}:
{
  imports = [
    ../../profiles/vm
  ];

  environment.systemPackages = with pkgs; [
    python3
    nodejs
    chromium
    xvfb-run
    xorg-server
    xauth
    x11vnc
    hydroxide
  ];

  pilz = {
    deployment.targetHost = "e3e-vm.ams1.as214958.net";
    deployment.tags = [ "infra" ];
    services.pve-container.network = {
      enable = true;
      address = [
        "10.10.10.21/24"
        "2a0e:8f02:f017::31/64"
      ];
    };
  };

  swapDevices = [
    {
      device = "/var/lib/swapfile";
      size = 16 * 1024; # 16 GiB
    }
  ];

  users.users = {
    e3e = {
      extraGroups = [
        "wheel"
      ];
      isNormalUser = true;
      openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKA4+3PkFptATzrWncxdj63SqZ747cDb8TqmdQFugvW7 ellie@card"
      ];
    };
  };

  system.stateVersion = "26.11";

  networking = {
    hostName = "e3e-vm";
    hostId = "1163b431";
  };
}
