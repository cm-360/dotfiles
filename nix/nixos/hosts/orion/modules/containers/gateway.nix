{ config, ... }:
let
  containerUidBase = config.containers.gateway.privateUsers;

  ids = import ../../../../containers/gateway/ids.nix;

  idmapFor =
    id:
    builtins.concatStringsSep " " [
      "u:1000:${builtins.toString (containerUidBase + id)}:1"
      "g:100:${builtins.toString (containerUidBase + id)}:1"
    ];
in
{
  containers.gateway.forwardPorts = [
    {
      containerPort = 80;
      hostPort = 80;
      protocol = "tcp";
    }
    {
      containerPort = 443;
      hostPort = 443;
      protocol = "tcp";
    }
  ];

  fileSystems."/nixos-containers/gateway/data/nginx/ssl" = {
    device = "/nixos-containers/gateway/data/certbot/conf";
    fsType = "none";
    options = [
      "bind"
      "ro"
      "nofail"
      "X-mount.idmap=${idmapFor ids.nginx}"
    ];
  };

  networking.firewall.allowedTCPPorts = [
    # HTTP(S)
    80
    443
  ];
}
