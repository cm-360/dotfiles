{
  config,
  pkgs,
  inputs,
  ...
}:
let
  inherit (config.networking) hostName;
  inherit (inputs.secrets) networks;

  wgPort = 51820;

  lanNetwork = networks.home-lan;
  wgNetwork = networks.home-wireguard;
in
{
  boot.kernel.sysctl = {
    "net.ipv4.ip_forward" = 1;
  };

  networking.firewall.allowedUDPPorts = [
    wgPort
  ];

  networking.wireguard = {
    enable = true;

    interfaces.wg0 = {
      ips = [ "${wgNetwork.hosts.${hostName}}/${builtins.toString wgNetwork.prefix}" ];
      listenPort = wgPort;
      privateKeyFile = config.sops.secrets."wireguard/private-key".path;

      allowedIPsAsRoutes = true;

      peers = [
        (rec {
          name = "athena";
          publicKey = inputs.secrets.wireguard.peers."${name}".publicKey;

          presharedKeyFile = config.sops.secrets."wireguard/preshared-key".path;

          allowedIPs = [
            "${wgNetwork.hosts.${name}}/32"
            networks.containers.${name}.subnetCIDR
          ];

          endpoint = "${lanNetwork.hosts.${name}}:${builtins.toString wgPort}";

          persistentKeepalive = 25; # to keep NAT tables alive
        })
      ];

      postSetup = ''
        # systemd-nspawn containers
        ${pkgs.iptables}/bin/iptables \
          -A FORWARD \
          -i wg0 -o br-nxc \
          -d ${networks.containers.${hostName}.subnetCIDR} \
          -j ACCEPT
        ${pkgs.iptables}/bin/iptables \
          -A FORWARD \
          -i br-nxc -o wg0 \
          -s ${networks.containers.${hostName}.subnetCIDR} \
          -j ACCEPT
      '';

      preShutdown = ''
        # systemd-nspawn containers
        ${pkgs.iptables}/bin/iptables \
          -D FORWARD \
          -i wg0 -o br-nxc \
          -d ${networks.containers.${hostName}.subnetCIDR} \
          -j ACCEPT
        ${pkgs.iptables}/bin/iptables \
          -D FORWARD \
          -i br-nxc -o wg0 \
          -s ${networks.containers.${hostName}.subnetCIDR} \
          -j ACCEPT
      '';
    };
  };
}
