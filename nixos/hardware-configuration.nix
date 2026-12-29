
# Hardware configuration for internal NVMe backup installation.
{ config, lib, pkgs, modulesPath, ... }:

{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  boot.initrd.availableKernelModules = [
    "xhci_pci"
    "nvme"
    "usbhid"
    "usb_storage"
    "uas"
    "sd_mod"
  ];

  boot.initrd.kernelModules = [ "dm-snapshot" ];

  boot.kernelModules = [ "kvm-amd" ];
  boot.extraModulePackages = [ ];

  # Internal NVMe encrypted root
  fileSystems."/" = {
    device = "/dev/mapper/luks-bf8aaa09-c450-47df-96d5-ac39590b7e1f";
    fsType = "ext4";
  };

  # Internal NVMe EFI partition
  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/DC3E-5D97";
    fsType = "vfat";
    options = [ "fmask=0077" "dmask=0077" ];
  };

  # Root encryption
  boot.initrd.luks.devices."luks-bf8aaa09-c450-47df-96d5-ac39590b7e1f".device =
    "/dev/disk/by-uuid/bf8aaa09-c450-47df-96d5-ac39590b7e1f";

  # Encrypted swap
  boot.initrd.luks.devices."luks-26f0579d-79fe-4ff9-96fa-f432718e7385".device =
    "/dev/disk/by-uuid/26f0579d-79fe-4ff9-96fa-f432718e7385";

  swapDevices = [
    {
      device = "/dev/mapper/luks-26f0579d-79fe-4ff9-96fa-f432718e7385";
    }
  ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

  hardware.cpu.amd.updateMicrocode =
    lib.mkDefault config.hardware.enableRedistributableFirmware;
}
