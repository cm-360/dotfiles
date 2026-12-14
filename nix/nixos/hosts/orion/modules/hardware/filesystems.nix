{ inputs, ... }:
let
  rootId = "712b0af3-c39d-4df1-a69f-89465c02f32d";
  bootId = "D007-3610";
in
{
  fileSystems = {
    "/" = {
      device = "/dev/disk/by-uuid/${rootId}";
      fsType = "btrfs";
      options = [ "subvol=@" ];
    };

    "/boot" = {
      device = "/dev/disk/by-uuid/${bootId}";
      fsType = "vfat";
      options = [
        "fmask=0077"
        "dmask=0077"
      ];
    };

    "/pool0" = {
      device = "sftp@${inputs.secrets.networks.home-lan.hosts.athena}:/pool0";
      fsType = "fuse.sshfs";
      options = [
        "_netdev"
        "allow_other"
        "noatime"
        "nodev"
        "nofail"
        "x-systemd.automount"
        # Map sftp:sftp -> cm360:users
        "idmap=user"
        "uid=1000"
        "gid=100"
        # SSH options
        "reconnect"
        "IdentityFile=/root/.ssh/id_ed25519"
        "ServerAliveInterval=15"
      ];
    };
  };

  swapDevices = [ ];
}
