{
  lib,
  config,
  ...
}: {
  options = {
    btop.enable =
      lib.mkEnableOption "btop";
  };

  config = lib.mkIf config.btop.enable {
    programs.btop = {
      enable = true;
      settings = {
        theme_background = true;
        truecolor = true;
        vim_keys = true;
      };
    };
  };
}
