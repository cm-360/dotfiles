{ lib, ... }:
let
  ids = import ./ids.nix;
in
{
  imports = [
    ./modules/services/dex.nix
    ./modules/services/lldap.nix
    ./modules/sops.nix
  ];

  users = {
    users = lib.mapAttrs (username: uid: {
      inherit uid;
      group = username;
      isSystemUser = true;
    }) ids;
    groups = lib.mapAttrs (_: gid: {
      inherit gid;
    }) ids;
  };

  system.stateVersion = "26.05";
}
