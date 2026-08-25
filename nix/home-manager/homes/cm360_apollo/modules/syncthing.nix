{
  config,
  inputs,
  ...
}:
{
  services.syncthing = {
    enable = true;

    key = config.sops.secrets."syncthing/key.pem".path;
    cert = config.sops.secrets."syncthing/cert.pem".path;

    settings = {
      devices = {
        jupiter.id = inputs.secrets.syncthing.devices.jupiter;
        galaxy.id = inputs.secrets.syncthing.devices.galaxy;
      };

      # TODO: https://docs.syncthing.net/users/versioning.html

      folders = {
        "azahar" = {
          label = "Azahar";
          path = "/data/cm360/Games/Consoles/3DS/Citra Data";
          devices = [ "jupiter" ];
        };
        "cemu" = {
          label = "Cemu";
          path = "/data/cm360/Games/Consoles/WiiU/Cemu Data";
          devices = [ "jupiter" ];
        };
        "dolphin" = {
          label = "Dolphin";
          path = "/data/cm360/Games/Consoles/Wii/Dolphin";
          devices = [ "jupiter" ];
        };
        "eden" = {
          label = "Eden";
          path = "/data/cm360/Games/Consoles/Switch/Yuzu";
          devices = [ "jupiter" ];
        };
        "ryubing" = {
          label = "Ryubing";
          path = "/data/cm360/Games/Consoles/Switch/Ryujinx";
          devices = [ "jupiter" ];
        };

        "osu" = {
          label = "osu!";
          path = "${config.xdg.dataHome}/osu";
          devices = [ "jupiter" ];
        };
        "prismlauncher" = {
          label = "Prism Launcher";
          path = "${config.xdg.dataHome}/PrismLauncher";
          devices = [ "jupiter" ];
        };
      };
    };
  };
}
