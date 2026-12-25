{self, ...}: {
  sops = {
    defaultSopsFile = "${self}/secrets/nixos-test.yaml";
    defaultSopsFormat = "yaml";
    age.keyFile = "/var/lib/sops-nix/key.txt";
  };
}
