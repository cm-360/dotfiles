{
  config,
  inputs,
  hostName,
  ...
}:
{
  imports = [
    inputs.sops-nix.homeManagerModules.sops
  ];

  sops = {
    defaultSopsFile = "${inputs.secrets}/sops/users/${config.home.username}_${hostName}/secrets.yaml";
    defaultSopsFormat = "yaml";

    age.keyFile = "${config.home.homeDirectory}/.config/sops/age/keys.txt";

    secrets = {
      "ssh/id_ed25519" = {
        mode = "0600";
        path = "${config.home.homeDirectory}/.ssh/id_ed25519";
      };
      "ssh/id_ed25519.pub" = {
        mode = "0644";
        path = "${config.home.homeDirectory}/.ssh/id_ed25519.pub";
      };
      "ssh/id_ed25519_sftp" = {
        mode = "0600";
        path = "${config.home.homeDirectory}/.ssh/id_ed25519_sftp";
      };
      "ssh/id_ed25519_sftp.pub" = {
        mode = "0644";
        path = "${config.home.homeDirectory}/.ssh/id_ed25519_sftp.pub";
      };

      "syncthing/key.pem".mode = "0600";
      "syncthing/cert.pem".mode = "0644";
    };
  };
}
