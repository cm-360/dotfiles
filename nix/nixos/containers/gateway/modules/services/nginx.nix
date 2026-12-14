{
  pkgs,
  inputs,
  ...
}:
let
  inherit (inputs.secrets)
    domain
    networks
    ;

  htmlDir = "/usr/share/nginx/html";
  sslDir = "/etc/nginx/ssl";

  sslConfig = {
    forceSSL = true;

    sslCertificate = "${sslDir}/live/${domain}/fullchain.pem";
    sslCertificateKey = "${sslDir}/live/${domain}/privkey.pem";
    sslTrustedCertificate = "${sslDir}/live/${domain}/chain.pem";
  };
in
{
  fileSystems = {
    ${htmlDir} = {
      device = "/host/data/nginx/html";
      fsType = "none";
      options = [
        "bind"
        "ro"
      ];
    };
    ${sslDir} = {
      device = "/host/data/nginx/ssl";
      fsType = "none";
      options = [
        "bind"
        "ro"
      ];
    };
    "/var/log/nginx" = {
      device = "/host/data/nginx/logs";
      fsType = "none";
      options = [
        "bind"
      ];
    };
  };

  networking.firewall.allowedTCPPorts = [
    80 # HTTP
    443 # HTTPS
  ];

  services.nginx = {
    enable = true;
    package = pkgs.nginxMainline;

    recommendedGzipSettings = true;
    recommendedOptimisation = true;
    recommendedProxySettings = true;
    recommendedTlsSettings = true;

    # https://configurator.tlsref.org/
    # https://www.ssllabs.com/ssltest/analyze.html

    virtualHosts = {
      ${domain} = sslConfig // {
        default = true;
        locations."/" = {
          root = "${htmlDir}/default/";
          tryFiles = "$uri $uri.html $uri/ =404";
        };
        locations."/vault/".proxyPass = "http://${networks.containers."orion".hosts."vaultwarden"}:8000/";
      };

      "headscale.${domain}" = sslConfig // {
        locations."/" = {
          proxyPass = "http://${networks.containers."orion".hosts."headscale"}:8080";
          proxyWebsockets = true;
          extraConfig = ''
            proxy_buffering off;
          '';
          # add_header Strict-Transport-Security "max-age=15552000; includeSubDomains" always;
        };
      };

      "jellyfin.${domain}" = sslConfig // {
        locations."/" = {
          proxyPass = "http://${networks.containers."athena".hosts."jellyfin"}:8096";
          proxyWebsockets = true;
          extraConfig = ''
            proxy_buffering off;
          '';
        };
      };

      "ldap.${domain}" = sslConfig // {
        locations."/".proxyPass = "http://${networks.containers."orion".hosts."identity"}:17170";
      };

      "qbittorrent.${domain}" = sslConfig // {
        locations."/".proxyPass = "http://${networks.home-wireguard.hosts."athena"}:8080";
      };

      "sso.${domain}" = sslConfig // {
        locations."/".proxyPass = "http://${networks.containers."orion".hosts."identity"}:5556";
      };

      "vault.${domain}" = sslConfig // {
        locations."/".proxyPass = "http://${networks.containers."orion".hosts."vaultwarden"}:8000";
      };
    };
  };
}
