{
  imports = [
    ./containers/expressvpn.nix
    ./containers/qbittorrent.nix
  ];

  users = {
    users.podman = {
      uid = 3000;
      group = "podman";
      isNormalUser = true;
      linger = true;
    };
    groups.podman = {
      gid = 3000;
    };
  };

  virtualisation = {
    oci-containers.backend = "podman";

    podman = {
      enable = true;
      defaultNetwork.settings.dns_enabled = true;
    };
  };
}
