{pkgs, ...}: let
  # For debugging the filepath is in "/config.homeDirectory/Library/Application Support/Anki2/addons/addonid/" on macOS and in "/config.homeDirectory/.local/share/anki/addons/addonid/" on NixOS
  onigiriSettings = builtins.toJSON {
    userName = "test";
    statsTitle = "Today's Stats";
  };
in {
  programs.anki = {
    enable = true;
    addons = [
      (pkgs.anki-utils.buildAnkiAddon (finalAttrs: {
        pname = "Onigiri";
        version = "main";
        src = pkgs.fetchFromGitHub {
          owner = "thepeacemonk";
          repo = "Onigiri";
          rev = finalAttrs.version;
          hash = "sha256-5UsnHZvOTKMO20aOgU6Dt0WY6Os5tCX6RT10NYmTGYQ=";
          postPatch = ''
            mkdir -p user_files
            cd user_files
            mkdir -p fonts main_bg profile profile_bg reviewer_bar_bg reviewer_bg sidebar_bg user_themes
            printf '%s\n' '${onigiriSettings}' > "settings_default"
          '';
        };
      }))
    ];
  };
}
