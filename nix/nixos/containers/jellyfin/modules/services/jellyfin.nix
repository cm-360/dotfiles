{ pkgs, ... }:
let
  # 10.11.11
  pkgs-jellyfin = import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/c27cdad491a991b11ed731760aa2ef8db0cb0410.tar.gz";
    sha256 = "1r58xn9xdka8bw710i431srl3dmy7dyrhd32rjv709f2mkb6m1ix";
  }) { inherit (pkgs.stdenv.hostPlatform) system; };

  bindMounts = [
    {
      to = "/media/libraries";
      from = "/host/pool0/libraries";
    }
    {
      to = "/media/torrents";
      from = "/host/pool0/torrents";
    }
    {
      to = "/var/cache/jellyfin";
      from = "/host/data/jellyfin/cache";
    }
    {
      to = "/var/lib/jellyfin";
      from = "/host/data/jellyfin/config";
    }
    # TODO: migrate paths in DB to above
    {
      to = "/cache";
      from = "/host/data/jellyfin/cache";
    }
    {
      to = "/config";
      from = "/host/data/jellyfin/config";
    }
  ];

  bindFileSystems = builtins.listToAttrs (
    map (mount: {
      name = mount.to;
      value = {
        device = mount.from;
        fsType = "none";
        options = [ "bind" ];
      };
    }) bindMounts
  );
in
{
  fileSystems = bindFileSystems;

  services.jellyfin = {
    enable = true;
    package = pkgs-jellyfin.jellyfin;

    # https://jellyfin.org/docs/general/networking/index.html
    openFirewall = true;
  };
}
