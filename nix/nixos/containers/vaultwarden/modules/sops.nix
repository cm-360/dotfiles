{
  config,
  inputs,
  ...
}:
{
  imports = [
    inputs.sops-nix.nixosModules.sops
  ];

  sops = {
    defaultSopsFile = "${inputs.secrets}/sops/hosts/${config.networking.hostName}/secrets.yaml";
    defaultSopsFormat = "yaml";

    age.sshKeyPaths = [ "/etc/ssh/host-keys/ssh_host_ed25519_key" ];

    secrets = {
      "vaultwarden/env" = {
        mode = "0600";
        owner = "vaultwarden";
      };
    };
  };
}
