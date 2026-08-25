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
        apollo.id = inputs.secrets.syncthing.devices.apollo;
        galaxy.id = inputs.secrets.syncthing.devices.galaxy;
      };

      folders = {
        "azahar" = {
          label = "Azahar";
          path = "${config.xdg.dataHome}/azahar-emu";
          devices = [ "apollo" ];
        };
        "cemu" = {
          label = "Cemu";
          path = "${config.xdg.dataHome}/Cemu";
          devices = [ "apollo" ];
        };
        "dolphin" = {
          label = "Dolphin";
          path = "${config.xdg.dataHome}/dolphin-emu";
          devices = [ "apollo" ];
        };
        "eden" = {
          label = "Eden";
          path = "${config.xdg.dataHome}/eden";
          devices = [ "apollo" ];
        };
        "ryubing" = {
          label = "Ryubing";
          path = "${config.xdg.configHome}/Ryujinx";
          devices = [ "apollo" ];
        };

        "osu" = {
          label = "osu!";
          path = "${config.xdg.dataHome}/osu";
          devices = [ "apollo" ];
        };
        "prismlauncher" = {
          label = "Prism Launcher";
          path = "${config.xdg.dataHome}/PrismLauncher";
          devices = [ "apollo" ];
        };
      };
    };
  };
}
