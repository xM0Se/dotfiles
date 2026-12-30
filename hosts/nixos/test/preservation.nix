{inputs, ...}: {
  imports = [
    inputs.preservation.nixosModules.default
  ];
  boot.tmp.cleanOnBoot = true;
  preservation = {
    enable = true;
    preserveAt."/persistent" = {
      directories = [
        "/var/lib/systemd/timers"
        "/var/lib/nixos"
        "/var/log"
        {
          directory = "/tmp";
          mode = "1777";
        }
      ];
      files = [
        {
          file = "/etc/ssh/ssh_host_rsa_key";
          how = "symlink";
          configureParent = true;
        }
        {
          file = "/etc/ssh/ssh_host_ed25519_key";
          how = "symlink";
          configureParent = true;
        }
        {
          file = "/var/lib/sops-nix/key.txt";
          mode = "600";
        }
        {
          file = "/etc/mashine-id";
          inInitrd = true;
        }
      ];
      users = {
        moritz = {
          directories = ["dotfiles"];
          files = [];
        };
        root = {
          #Specify user home when it is not `/home/${user}`
          home = "/root";
          directories = [];
          files = [];
        };
      };
    };
  };
  systemd.suppressedSystemUnits = ["systemd-machine-id-commit.service"];
}
