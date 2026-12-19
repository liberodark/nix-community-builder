{ lib, ... }:

{
  imports = [
    ./hardware.nix
  ]
  ++ map (f: ../../modules + "/${f}") (
    builtins.filter (path: builtins.match ".*\\.nix" path != null) (
      builtins.attrNames (builtins.readDir ../../modules)
    )
  )
  ++ map (f: ../../extras + "/${f}") (
    builtins.filter (path: builtins.match ".*\\.nix" path != null) (
      builtins.attrNames (builtins.readDir ../../extras)
    )
  );

  # Bootloader.
  boot.loader.systemd-boot.enable = true;

  nix.gc.options = lib.mkForce "--delete-older-than 180d";

  deployment.targetHost = "91.224.148.22";

  networking = {
    useNetworkd = true;
    useDHCP = false;
    hostName = "build01";
    domain = "ynh.ovh";
    hostId = "e48886f0"; # head -c4 /dev/urandom | od -A none -t x4 | sed 's/ //'
  };

  disko.devices = import ./disko.nix;

  systemd.network.networks."10-uplink" = {
    enable = true;
    matchConfig.MACAddress = "90:5a:08:31:c3:d6";
    address = [
      "91.224.148.22/32"
      "2a03:7220:8080:3900::1/56"
    ];
    routes = [
      {
        Gateway = "91.224.148.0";
        GatewayOnLink = true;
      }
      {
        Gateway = "2a03:7220:8080::1";
        GatewayOnLink = false;
      }
    ];
    linkConfig.RequiredForOnline = "routable";
  };

  system.stateVersion = "24.11";
}
