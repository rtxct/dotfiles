{
  config,
  lib,
  pkgs,
  modulesPath,
  ...
}:
{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  boot.initrd.availableKernelModules = [
    "xhci_pci"
    "ahci"
    "nvme"
    "uas"
    "usb_storage"
    "usbhid"
    "sd_mod"
  ];

  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModulePackages = [ ];

  fileSystems."/" = {
    device = "/dev/mapper/luks-3685d201-3054-4057-bc52-25b67f854ce4";
    fsType = "ext4";
  };

  boot.initrd.luks.devices."luks-3685d201-3054-4057-bc52-25b67f854ce4".device =
    "/dev/disk/by-uuid/3685d201-3054-4057-bc52-25b67f854ce4";

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/BC49-FEAE";
    fsType = "vfat";
    options = [
      "fmask=0077"
      "dmask=0077"
    ];
  };

  swapDevices = [
    { device = "/dev/disk/by-uuid/3f11bbd5-9fa9-495b-8d85-d87ac52ac2d8"; }
  ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
