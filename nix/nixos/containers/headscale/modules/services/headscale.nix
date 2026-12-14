{
  config,
  pkgs,
  inputs,
  ...
}:
let
  # 0.29.4
  pkgs-headscale = import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/55ba7f49ef2962b42cbd126522b7df5f95037679.tar.gz";
    sha256 = "1c84q65az45wzfqcnhjw20rv46mi20a0qp7s7xgxdff9amr86vmj";
  }) { inherit (pkgs.stdenv.hostPlatform) system; };
in
{
  fileSystems = {
    "/var/lib/headscale" = {
      device = "/host/data/headscale";
      fsType = "none";
      options = [ "bind" ];
    };
  };

  networking.firewall.allowedTCPPorts = [
    8080 # HTTP
  ];

  services.headscale = {
    enable = true;
    package = pkgs-headscale.headscale;

    address = "0.0.0.0";
    port = 8080;

    settings = {
      server_url = "https://headscale.${inputs.secrets.domain}";

      trusted_proxies = [
        "${inputs.secrets.networks.containers.orion.hosts.gateway}/32"
      ];

      noise.private_key_path = config.sops.secrets."headscale/noise_private_key".path;

      prefixes.allocation = "random"; # sequential, random

      # derp.server = {
      #   enabled = false;
      #   private_key_path = config.sops.secrets."headscale/derp_server_private_key".path;
      # };

      dns = {
        base_domain = "tailnet.${inputs.secrets.domain}";

        nameservers.global = [
          # AdGuard
          "94.140.14.14"
          "94.140.15.15"
          "2a10:50c0::ad1:ff"
          "2a10:50c0::ad2:ff"
        ];
      };
    };
  };
}
