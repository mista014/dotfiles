{
  zramSwap = {
    enable = true;
    priority = 100;
    memoryPercent = 100;
    algorithm = "lz4";
  };
  boot.kernel.sysctl = {
    "vm.swappiness" = 180;
    "vm.page-cluster" = 0;
  };
}
