{
  config,
  pkgs,
  inputs,
  ...
}:
let
  inherit (inputs.secrets) networks;
in
{
  networking.firewall.interfaces."wg0".allowedTCPPorts = [
    # qBittorrent
    8080
  ];

  # https://hub.docker.com/r/misioslav/expressvpn
  virtualisation.oci-containers.containers.expressvpn =
    let
      tag = "14.1.0.13058";
    in
    {
      image = "misioslav/expressvpn:${tag}";
      imageFile = pkgs.dockerTools.pullImage {
        imageName = "docker.io/misioslav/expressvpn";
        finalImageTag = tag;
        imageDigest = "sha256:892c96af4c3c3d8f048eff86331d86ce50eabcf739301a9667459af6ccc47e3d";
        sha256 = "sha256-eY/cTrCRyehv+2JpEdcqzsOaO3BEX/r9tCskg1mxN9U=";
      };

      podman.user = "podman";

      ports = [
        # qBittorrent
        "8080:8080"
      ];

      environment = {
        SERVER = "smart";
        ALLOW_LAN = "true";
        LAN_CIDR = builtins.concatStringsSep "," [
          networks.home-wireguard.subnetCIDR
          "${networks.containers.orion.gateway}/32"
          "${networks.containers.orion.hosts.gateway}/32"
        ];
        WHITELIST_DNS = "9.9.9.9";
      };
      environmentFiles = [
        config.sops.secrets."podman/expressvpn/env".path
      ];

      capabilities.NET_ADMIN = true;
      devices = [ "/dev/net/tun" ];
      privileged = true;
    };
}
