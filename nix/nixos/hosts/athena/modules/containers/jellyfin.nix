{ config, ... }:
let
  containerUidBase = config.containers.jellyfin.privateUsers;

  ids = import ../../../../containers/jellyfin/ids.nix;

  idmapFor =
    id:
    builtins.concatStringsSep " " [
      "u:1000:${builtins.toString (containerUidBase + id)}:1"
      "g:100:${builtins.toString (containerUidBase + id)}:1"
    ];
in
{
  containers.jellyfin.bindMounts = {
    pool0-libraries = {
      hostPath = "/nixos-containers/jellyfin/.pool0-libraries-mapped";
      mountPoint = "/host/pool0/libraries:noidmap";
      isReadOnly = true;
    };
    pool0-torrents = {
      hostPath = "/nixos-containers/jellyfin/.pool0-torrents-mapped";
      mountPoint = "/host/pool0/torrents:noidmap";
      isReadOnly = true;
    };
  };

  fileSystems =
    builtins.mapAttrs
      (_: device: {
        inherit device;
        fsType = "none";
        options = [
          "bind"
          "ro"
          "nofail"
          "X-mount.idmap=${idmapFor ids.jellyfin}"
        ];
      })
      {
        "/nixos-containers/jellyfin/.pool0-libraries-mapped" = "/pool0/cm360/libraries";
        "/nixos-containers/jellyfin/.pool0-torrents-mapped" = "/pool0/cm360/torrents";
      };
}
