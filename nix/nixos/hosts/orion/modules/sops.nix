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

    age.sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];

    secrets = {
      "hashed_passwords/root".neededForUsers = true;
      "hashed_passwords/cm360".neededForUsers = true;

      "nix/signing-keys/${config.networking.hostName}-0-private".mode = "0600";
      "nix/signing-keys/${config.networking.hostName}-0-public".mode = "0644";

      "ssh/id_ed25519" = {
        mode = "0600";
        path = "/root/.ssh/id_ed25519";
      };
      "ssh/id_ed25519.pub" = {
        mode = "0644";
        path = "/root/.ssh/id_ed25519.pub";
      };

      "wireguard/preshared-key".mode = "0600";
      "wireguard/private-key".mode = "0600";
      "wireguard/public-key".mode = "0644";
    };
  };
}
