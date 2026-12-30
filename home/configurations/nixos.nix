{
  self,
  inputs,
  pkgs,
  ...
}: {
  imports = [
    # ../modules/common/vesktop
    ../modules/common/zsh
    ../modules/common/git
    # ../modules/common/sops
    ../modules/common/vicinae
    ../modules/common/radicle
    ../modules/common/ghostty
    ../modules/common/neru
    ../modules/common/wallpaper
    ../modules/nixos/hyprland
    ../modules/nixos/waybar
    ../modules/nixos/hyprlock
    ../modules/nixos/anki
    ../modules/common/orcaslicer
    ../modules/common/stylix
  ];

  orcaslicer.enable = true;
  git.enable = true;
  vicinae.enable = true;
  radicle.enable = true;
  ghostty.enable = true;
  zsh.enable = true;
  wallpaper.enable = true;
  nixpkgs.config.allowUnfree = true;

  home = {
    packages = [
      inputs.colmena.packages.${pkgs.stdenv.hostPlatform.system}.colmena
      pkgs.sops
      # pkgs.tor-browser
      pkgs.mullvad-browser
      pkgs.freecad
      pkgs.kicad
      pkgs.libreoffice
      self.packages.${pkgs.stdenv.hostPlatform.system}.nvim
      pkgs.twingate
    ];

    sessionVariables = {
      EDITOR = "nvim";
      PAGER = "bat";
    };
    stateVersion = "27.05";
  };
  programs.home-manager.enable = true;
}
