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

  home.file = {
    # https://www.reddit.com/r/SteamDeck/comments/wlvjha/comment/ijvrh4g/
    gaming-return = {
      target = "Desktop/Return.desktop";
      text = ''
        [Desktop Entry]
        Name=Return to Gaming Mode
        Exec=qdbus org.kde.Shutdown /Shutdown org.kde.Shutdown.logout
        Icon=steamdeck-gaming-return
        Terminal=false
        Type=Application
        StartupNotify=false
      '';
    };
  };

  services.kdeconnect.enable = true;

  programs.home-manager.enable = true;
  home.stateVersion = "26.05";
}
