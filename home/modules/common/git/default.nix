{
  lib,
  pkgs,
  config,
  ...
}: {
  options = {
    git.enable =
      lib.mkEnableOption "enables git";
  };

  config = lib.mkIf config.git.enable {
    programs = {
      git = {
        enable = true;
        settings = {
          user = {
            name = "xM0Se";
            email = "git@xM0Se.dev";
            signingKey = "4A5978B7AF158629E93E571EF672D852B24EEB14";
          };
          alias = {
            cm = "commit -m";
            co = "checkout";
            sw = "switch";
            br = "branch";
            ci = "commit";
            ca = "commit --amend";
            aa = "add --all";
            a = "add .";
            unstage = "reset HEAD --";
            pl = "pull";
            ps = "push";
            l = "log --oneline";
            lg = "log --oneline --graph --decorate";
            last = "log -1 HEAD";
            st = "status";
          };
        };
        ignores = [
          "*.swp"
          "*.DS_Store"
        ];
        signing = {
          key = "4A5978B7AF158629E93E571EF672D852B24EEB14";
          signByDefault = true;
        };
      };

      delta = {
        enable = true;
        enableGitIntegration = true;
        options = {
          decorations = {
            commit-decoration-style = "bold yellow box ul";
            file-decoration-style = "none";
            file-style = "bold yellow ul";
          };
          features = "decorations";
          whitespace-error-style = "22 reverse";
        };
      };

      gpg = {
        enable = true;
        mutableKeys = true;
        publicKeys = [
          {
            text = ''
              -----BEGIN PGP PUBLIC KEY BLOCK-----

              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
              =AtXv
              -----END PGP PUBLIC KEY BLOCK-----
            '';
            trust = "ultimate";
          }
        ];
      };
    };

    services.gpg-agent = {
      enable = true;
      defaultCacheTtl = 1800; # 30min
      maxCacheTtl = 7200; # 2h
      enableSshSupport =
        if pkgs.stdenv.hostPlatform.isDarwin
        then true
        else false;
      pinentry.package =
        if pkgs.stdenv.hostPlatform.isDarwin
        then pkgs.pinentry_mac
        else pkgs.pinentry-curses;
    };
  };
}
