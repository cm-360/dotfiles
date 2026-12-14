{
  config,
  pkgs,
  inputs,
  ...
}:
let
  # 0.6.3
  pkgs-lldap = import (builtins.fetchGit {
    name = "nixpkgs-lldap";
    url = "https://github.com/NixOS/nixpkgs/";
    ref = "refs/heads/nixos-unstable";
    rev = "ef34387ddd751e1ab8857adf4676492d32eb24ec";
  }) { inherit (pkgs.stdenv.hostPlatform) system; };
in
{
  fileSystems = {
    "/var/lib/private/lldap" = {
      device = "/host/data/lldap";
      fsType = "none";
      options = [ "bind" ];
    };
  };

  networking.firewall.allowedTCPPorts = [
    3890 # LDAP
    6360 # LDAPS
    17170 # HTTP
  ];

  services.lldap = {
    enable = true;
    package = pkgs-lldap.lldap;

    # https://github.com/lldap/lldap/blob/main/lldap_config.docker_template.toml
    settings = {
      # database_url = "sqlite:///var/lib/private/lldap/users.db?mode=rwc";
      force_ldap_user_pass_reset = "always";
      http_url = "https://ldap.${inputs.secrets.domain}";
      key_file = "";
      ldap_base_dn = inputs.secrets.lldap.base_dn;
      ldap_user_pass_file = config.sops.secrets."lldap/ldap_user_pass".path;
    };

    # https://github.com/lldap/lldap/blob/main/docs/install.md
    environment = {
      LLDAP_KEY_SEED_FILE = config.sops.secrets."lldap/key_seed".path;
      LLDAP_JWT_SECRET_FILE = config.sops.secrets."lldap/jwt_secret".path;
      # SSL
      # LLDAP_LDAPS_OPTIONS__ENABLED = "true";
      # LLDAP_LDAPS_OPTIONS__CERT_FILE = "/ssl/cert.pem";
      # LLDAP_LDAPS_OPTIONS__KEY_FILE = "/ssl/key.pem";
    };

    environmentFile = config.sops.secrets."lldap/smtp_env".path;
  };
}
