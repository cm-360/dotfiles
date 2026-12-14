{
  config,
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

    secrets = mkSecretsFor "headscale" [
      "headscale/noise_private_key"
      # "headscale/derp_server_private_key"
    ];
  };
}
