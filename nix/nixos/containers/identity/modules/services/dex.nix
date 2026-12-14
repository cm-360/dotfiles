{
  config,
  pkgs,
  inputs,
  ...
}:
let
  # 2.45.1
  pkgs-dex = import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/c27cdad491a991b11ed731760aa2ef8db0cb0410.tar.gz";
    sha256 = "1r58xn9xdka8bw710i431srl3dmy7dyrhd32rjv709f2mkb6m1ix";
  }) { inherit (pkgs.stdenv.hostPlatform) system; };
in
{
  networking.firewall.allowedTCPPorts = [
    5556 # HTTP
  ];

  services.dex = {
    enable = true;
    package = pkgs-dex.dex-oidc;

    environmentFile = config.sops.secrets."dex/env".path;

    # https://github.com/dexidp/dex/blob/master/config.yaml.dist
    settings = {
      issuer = "https://sso.${inputs.secrets.domain}";
      storage = {
        type = "memory";
      };
      web = {
        http = "0.0.0.0:5556";
      };
      frontend = {
        issuer = inputs.secrets.domain;
        theme = "dark";
      };
      enablePasswordDB = true;

      staticClients = [
        {
          id = "jellyfin";
          name = "Jellyfin";
          redirectURIs = [
            "https://jellyfin.${inputs.secrets.domain}/sso/OID/redirect/dex"
            "https://jellyfin.${inputs.secrets.domain}/sso/OID/r/dex"
          ];
          secretFile = config.sops.secrets."dex/client_secrets/jellyfin".path;
        }
      ];

      # https://dexidp.io/docs/connectors/
      connectors = [
        {
          # https://dexidp.io/docs/connectors/ldap/
          type = "ldap";
          id = "ldap";
          name = "LDAP";

          config = {
            host = "127.0.0.1:3890";

            insecureNoSSL = true;

            bindDN = "uid=$LDAP_BIND_USER,ou=people,${inputs.secrets.lldap.base_dn}";
            bindPW = "$LDAP_BIND_PASS";

            usernamePrompt = "SSO Username";

            userSearch = {
              baseDN = "ou=people,${inputs.secrets.lldap.base_dn}";
              filter = "(objectClass=person)";
              username = "uid";
              idAttr = "uid";
              emailAttr = "mail";
              nameAttr = "display_name";
              preferredUsernameAttr = "uid";
            };

            groupSearch = {
              baseDN = "ou=groups,${inputs.secrets.lldap.base_dn}";
              filter = "(objectClass=group)";
              userMatchers = [
                {
                  userAttr = "uid";
                  groupAttr = "member";
                }
              ];
              nameAttr = "display_name";
            };
          };
        }
      ];
    };
  };
}
