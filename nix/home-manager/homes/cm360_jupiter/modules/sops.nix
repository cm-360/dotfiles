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
      "syncthing/key.pem".mode = "0600";
      "syncthing/cert.pem".mode = "0644";
    };
  };
}
