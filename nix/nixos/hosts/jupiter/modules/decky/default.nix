{
  pkgs,
  inputs,
  ...
}:
let
  steamNixPackages = inputs.steam-nix.packages.${pkgs.stdenv.hostPlatform.system};

  themePkgs = steamNixPackages.themes;
  pluginPkgs = steamNixPackages.plugins;
in
{
  imports = [
    inputs.steam-nix.nixosModules.default
  ];

  environment.systemPackages = [
    steamNixPackages.shortcuts-vdf-tool
  ];

  steamNix.decky.themes = {
    avatar-customization-suite = {
      package = themePkgs.avatar-customization-suite;
      config = {
        "Options are [avatar] [status]." = "Normal Dot";
      };
    };
    centered-home = {
      package = themePkgs.centered-home;
    };
    clean-gameview = {
      package = themePkgs.clean-gameview;
    };
    dellyvolume = {
      package = themePkgs.dellyvolume;
    };
    hide-volume-label = {
      package = themePkgs.hide-volume-label;
    };
    round = {
      package = themePkgs.round;
    };
    rounded-keyboard = {
      package = themePkgs.rounded-keyboard;
    };
  };

  steamNix.decky.plugins = with pluginPkgs; [
    css-loader
    steamgriddb
    tailscale-control
  ];
}
