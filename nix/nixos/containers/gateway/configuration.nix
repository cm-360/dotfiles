{ lib, ... }:
let
  ids = import ./ids.nix;
in
{
  imports = [
    # ./modules/services/certbot.nix
    ./modules/services/nginx.nix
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
