{
  pkgs,
  inputs,
  ...
}:
{
  nixpkgs.overlays = [
    inputs.nix-vscode-extensions.overlays.default
  ];

  programs.vscodium = {
    enable = true;
    package = pkgs.vscodium;

    # https://github.com/nix-community/nix-vscode-extensions
    profiles.default.extensions =
      # https://marketplace.visualstudio.com/vscode
      (with pkgs.vscode-marketplace; [
        ms-python.python
        ms-toolsai.jupyter-keymap
        ms-toolsai.jupyter-renderers
        ms-toolsai.vscode-jupyter-cell-tags
        ms-toolsai.vscode-jupyter-slideshow
        mtxr.sqltools
        myriad-dreamin.tinymist
        pkief.material-icon-theme
        pkief.material-product-icons
        svelte.svelte-vscode
        tamasfe.even-better-toml
        tomoki1207.pdf
      ])
      # https://open-vsx.org/
      ++ (with pkgs.open-vsx; [
        akamud.vscode-theme-onedark
        charliermarsh.ruff
        dbaeumer.vscode-eslint
        esbenp.prettier-vscode
        foxundermoon.shell-format
        golang.go
        jeanp413.open-remote-ssh
        jebbs.plantuml
        jkillian.custom-local-formatters
        jnoortheen.nix-ide
        maelvalais.autoconf
        mechatroner.rainbow-csv
        ms-python.debugpy
        ms-toolsai.jupyter
        reditorsupport.r
        reditorsupport.r-syntax
      ]);
  };
}
