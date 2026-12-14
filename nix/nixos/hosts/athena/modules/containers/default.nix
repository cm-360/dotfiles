{
  config,
  lib,
  inputs,
  ...
}:
let
  network = inputs.secrets.networks.containers.${config.networking.hostName};

  # https://www.freedesktop.org/software/systemd/man/latest/systemd-nspawn.html#--private-users=
  uidBase = 1879048192; # start after systemd's range
  uidRangeSize = 65536;

  containerNames = [
    "jellyfin"
  ];

  generated =
    lib.foldl'
      (
        acc: name:
        let
          containerId = inputs.secrets.containers.guests.${name};
          containerUidBase = uidBase + (containerId * uidRangeSize);

          ids = import ../../../../containers/${name}/ids.nix;

          idmapFor =
            id:
            builtins.concatStringsSep " " [
              "u:1000:${builtins.toString (containerUidBase + id)}:1"
              "g:100:${builtins.toString (containerUidBase + id)}:1"
            ];
        in
        {
          containers = acc.containers // {
            ${name} = {
              autoStart = lib.mkDefault true;
              ephemeral = true;

              privateUsers = containerUidBase;
              extraFlags = [ "--private-users-ownership=auto" ];

              privateNetwork = true;
              hostBridge = "br-nxc";
              # localAddress = "0.0.0.0/0";

              bindMounts = {
                host-data = {
                  hostPath = "/nixos-containers/${name}/.data-mapped";
                  mountPoint = "/host/data:noidmap";
                  isReadOnly = false;
                };
                ssh-host-keys = {
                  hostPath = "/nixos-containers/${name}/ssh/host-keys";
                  mountPoint = "/etc/ssh/host-keys:idmap";
                  isReadOnly = true;
                };
              };

              nixpkgs = inputs.nixos-stable;

              specialArgs = {
                inherit inputs;
                container = {
                  id = containerId;
                };
              };

              config = {
                imports = [ ../../../../containers/${name}/configuration.nix ];

                boot.isNspawnContainer = true;

                networking = {
                  hostName = "nxc-${name}";
                  useHostResolvConf = lib.mkForce false;
                };

                services.resolved.enable = true;

                systemd.network = {
                  enable = true;

                  networks."20-lan" = {
                    matchConfig.Type = "ether";
                    networkConfig = {
                      Address = [ "${network.hosts.${name}}/${builtins.toString network.prefix}" ];
                      Gateway = network.gateway;
                      DNS = [ "9.9.9.9" ]; # Quad9
                      DHCP = "no";
                    };
                  };
                };
              };
            };
          };

          fileSystems =
            acc.fileSystems
            // lib.mapAttrs' (
              user: id:
              lib.nameValuePair "/nixos-containers/${name}/.data-mapped/${user}" {
                device = "/nixos-containers/${name}/data/${user}";
                fsType = "none";
                options = [
                  "bind"
                  "nofail"
                  "X-mount.idmap=${idmapFor id}"
                ];
              }
            ) ids;
        }
      )
      {
        containers = {
          jellyfin = import ../../../../containers/jellyfin/container.nix;
        };
        fileSystems = { };
      }
      containerNames;

  tmpfilesRules = builtins.concatMap (name: [
    "d /nixos-containers/${name} 0755 root root"
    "d /nixos-containers/${name}/data 0755 1000 users"
    "d /nixos-containers/${name}/ssh/host-keys 0755 root root"
  ]) containerNames;
in
{
  imports = [
    ./jellyfin.nix
  ];

  inherit (generated)
    containers
    fileSystems
    ;

  networking.nat = {
    enable = true;

    internalInterfaces = [ "br-nxc" ];
    externalInterface = "enp0s20f0u4";
  };

  systemd.network = {
    enable = true;

    # upstream connectivity is managed by NetworkManager
    # https://wiki.nixos.org/wiki/Systemd/networkd#When_to_use
    wait-online.enable = false;

    netdevs = {
      "20-br-nxc".netdevConfig = {
        Kind = "bridge";
        Name = "br-nxc";
      };
    };

    networks = {
      "20-br-nxc" = {
        matchConfig.Name = "br-nxc";
        address = [
          "${network.gateway}/${builtins.toString network.prefix}"
        ];
      };
    };
  };

  systemd.tmpfiles.rules = tmpfilesRules;
}
