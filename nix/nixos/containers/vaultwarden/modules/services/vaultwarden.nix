{
  config,
  pkgs,
  inputs,
  ...
}:
let
  # 1.37.4
  pkgs-vaultwarden = import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/7dd199b0e2993e37b4775ed66b1c291699608c9f.tar.gz";
    sha256 = "08kxnni9l87i089hy7p9a7yr64w6h9x5m2cc7k2hn455hidm9mm3";
  }) { inherit (pkgs.stdenv.hostPlatform) system; };
in
{
  fileSystems = {
    "/var/lib/vaultwarden" = {
      device = "/host/data/vaultwarden";
      fsType = "none";
      options = [ "bind" ];
    };
  };

  networking.firewall.allowedTCPPorts = [
    8000 # HTTP
  ];

  services.vaultwarden = {
    enable = true;

    package = pkgs-vaultwarden.vaultwarden;
    webVaultPackage = pkgs-vaultwarden.vaultwarden.webvault;

    # TODO: https://github.com/dani-garcia/vaultwarden/wiki/Configuration-overview
    # TODO: https://github.com/dani-garcia/vaultwarden/wiki/Hardening-Guide

    domain = "vault.${inputs.secrets.domain}";

    # https://github.com/dani-garcia/vaultwarden/blob/main/.env.template
    config = {
      SIGNUPS_ALLOWED = "false";
      INVITATION_ORG_NAME = inputs.secrets.domain;

      ROCKET_ADDRESS = "0.0.0.0";
      ROCKET_PORT = "8000";
    };

    environmentFile = config.sops.secrets."vaultwarden/env".path;
  };
}
