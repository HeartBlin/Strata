{
  boot.kernelModules = [ "kvm-amd" ];
  hardware = {
    cpu.amd.updateMicrocode = true;
    enableRedistributableFirmware = true;
  };
}
