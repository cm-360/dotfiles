{
  config,
  pkgs,
  ...
}:
let
  homeDir = "${config.users.defaultUserHome}/podman";

  idmap = builtins.concatStringsSep " " [
    "u:1000:${builtins.toString config.users.users.podman.uid}:1"
    "g:100:${builtins.toString config.users.groups.podman.gid}:1"
  ];

  resolvConf = pkgs.writeText "resolv.conf" ''
    nameserver 100.64.100.1
  '';
in
{
  fileSystems."${homeDir}/qbittorrent/downloads" = {
    device = "/pool0/cm360/torrents";
    fsType = "none";
    options = [
      "bind"
      "nofail"
      "X-mount.idmap=${idmap}"
    ];
  };

  systemd.services.podman-qbittorrent = {
    after = [ "podman-expressvpn.service" ];
    requires = [ "podman-expressvpn.service" ];
  };

  # https://github.com/linuxserver/docker-qbittorrent
  # https://hub.docker.com/r/linuxserver/qbittorrent
  virtualisation.oci-containers.containers.qbittorrent =
    let
      tag = "5.3.1";
    in
    {
      image = "linuxserver/qbittorrent:${tag}";
      imageFile = pkgs.dockerTools.pullImage {
        imageName = "lscr.io/linuxserver/qbittorrent";
        finalImageTag = tag;
        imageDigest = "sha256:7a08ca4ff732127d241e96d8623b84cfc852ec76114bea8cd50e529b132c15aa";
        sha256 = "sha256-+YNkjitqT3kHQkEQBDT87tS+xfDAayDPi4hGhRa1lEY=";
      };

      podman.user = "podman";

      networks = [ "container:expressvpn" ];

      volumes = [
        "${homeDir}/qbittorrent/data:/config"
        "${homeDir}/qbittorrent/downloads:/downloads"
        "${resolvConf}:/etc/resolv.conf:ro"
      ];

      environment = {
        TZ = "Etc/UTC";
        WEBUI_PORT = "8080";
        TORRENTING_PORT = "6881";
      };

      extraOptions = [
        "--userns=keep-id"
        "--group-add=keep-groups"
      ];
    };
}
