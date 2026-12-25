{
  rpi = import ./RbPi5;
  mini = import ./darwin/mini;
  ssh-honeypot = import ./servers/ssh-honeypot;
  server-01 = import ./servers/server-01;
  server-02 = import ./servers/server-02;
  test-nixos = import ./nixos/test;
  laptop-nixos = import ./nixos/laptop;
}
