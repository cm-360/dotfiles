{
  config,
  pkgs,
  ...
}:
{
  imports = [
    ../../modules/comma.nix

    ./modules/sops.nix
  ];

  home.username = "cm360";
  home.homeDirectory = "/home/${config.home.username}";

  home.packages = with pkgs; [
    bat
    ccze
    eza
    ffmpeg
    jq
    p7zip
    python313
    ripgrep
    tree
    yt-dlp
    zoxide
  ];

  programs.home-manager.enable = true;
  home.stateVersion = "25.11";
}
