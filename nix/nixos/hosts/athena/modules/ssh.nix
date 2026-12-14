{ config, ... }:
let
  uid = 2000;
  gid = 2000;

  idmap = builtins.concatStringsSep " " [
    "u:1000:${builtins.toString uid}:1"
    "g:100:${builtins.toString gid}:1"
  ];
in
{
  users = {
    users.sftp = {
      inherit uid;
      group = "sftp";
      isSystemUser = true;
    };

    groups.sftp = {
      inherit gid;
    };
  };

  fileSystems."/sftp/pool0" = {
    device = "/pool0";
    fsType = "none";
    options = [
      "bind"
      "nofail"
      "X-mount.idmap=${idmap}"
    ];
  };

  services.openssh.extraConfig = ''
    Match User sftp
      ForceCommand internal-sftp
      ChrootDirectory /sftp
      AllowTCPForwarding no
      X11Forwarding no
  '';

  systemd.tmpfiles.rules = [
    "L+ /etc/ssh/authorized_keys.d/sftp - - - - ${config.sops.secrets."sftp/authorized_keys".path}"
    "d /sftp 1755 root root"
  ];
}
