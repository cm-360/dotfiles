{ pkgs, ... }:
{
  imports = [
    ../../modules/comma.nix
    ../../modules/plasma
    ../../modules/spicetify.nix

    ./modules/sops.nix
    ./modules/stardew-valley.nix
    ./modules/steam.nix
    ./modules/syncthing.nix
  ];

  home.packages = with pkgs; [
    # Games
    craftland-launcher
    (heroic.override {
      extraPkgs =
        ps: with ps; [
          gamescope
          gamemode
        ];
    })
    prismlauncher

    # Emulators
    azahar
    cemu
    dolphin-emu
    eden
    melonds
    mgba
    ryubing

    # Command line utilities
    eza
    p7zip
    ripgrep
    tree
    zoxide
  ];

  services.kdeconnect.enable = true;

  programs.home-manager.enable = true;
  home.stateVersion = "26.05";
}
