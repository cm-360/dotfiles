{
  config,
  lib,
  inputs,
  ...
}:
let
  mkSecretsFor =
    owner: secrets:
    builtins.listToAttrs (
      map (name: {
        inherit name;
        value = {
          mode = "0600";
          inherit owner;
        };
      }) secrets
    );
in
{
  imports = [
    inputs.sops-nix.nixosModules.sops
  ];

  sops = {
    defaultSopsFile = "${inputs.secrets}/sops/hosts/${config.networking.hostName}/secrets.yaml";
    defaultSopsFormat = "yaml";

    age.sshKeyPaths = [ "/etc/ssh/host-keys/ssh_host_ed25519_key" ];

    secrets = lib.attrsets.mergeAttrsList [
      (mkSecretsFor "root" [
        "dex/client_secrets/headscale"
        "dex/client_secrets/jellyfin"
        "dex/env"
      ])
      (mkSecretsFor "lldap" [
        "lldap/key_seed"
        "lldap/jwt_secret"
        "lldap/ldap_user_pass"
        "lldap/smtp_env"
      ])
    ];
  };
}
