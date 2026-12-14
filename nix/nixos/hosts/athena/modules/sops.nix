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

    age.sshKeyPaths = [ "/persist/etc/ssh/ssh_host_ed25519_key" ];

    secrets = {
      "hashed_passwords/root".neededForUsers = true;
      "hashed_passwords/cm360".neededForUsers = true;

      "podman/expressvpn/env" = {
        mode = "0600";
        owner = "podman";
      };

      "sftp/authorized_keys".mode = "0644";

      "wireguard/preshared-key".mode = "0600";
      "wireguard/private-key".mode = "0600";
      "wireguard/public-key".mode = "0644";

      "zsh/pool0.key" = {
        format = "binary";
        sopsFile = "${inputs.secrets}/sops/hosts/${config.networking.hostName}/pool0.key";
        mode = "0600";
        path = "/etc/pool0.key";
      };
    };
  };
}
