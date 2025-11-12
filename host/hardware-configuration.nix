{ config, lib, pkgs, modulesPath, ... }:

{
  imports =
    [ (modulesPath + "/installer/scan/not-detected.nix") ];

  hardware.bluetooth.enable = true;
  hardware.uinput.enable = true;
  hardware.graphics.enable = true;

  boot.initrd.availableKernelModules = [ "nvme" "xhci_pci" "usb_storage" "sd_mod" ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-amd" "uinput" ];
  boot.extraModulePackages = [ ];
  boot.resumeDevice = "/dev/disk/by-uuid/6c499aa4-b3f3-4743-8f20-096b1c6c848e";

  fileSystems."/" =
    { device = "/dev/disk/by-uuid/6c499aa4-b3f3-4743-8f20-096b1c6c848e";
      fsType = "ext4";
    };

  boot.initrd.luks.devices."luks-48a9bcff-5ee3-4eb9-bb42-acf070449a7e".device = "/dev/disk/by-uuid/48a9bcff-5ee3-4eb9-bb42-acf070449a7e";

  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/3C31-A7B9";
      fsType = "vfat";
      options = [ "fmask=0077" "dmask=0077" ];
    };

  swapDevices = [ ];

  networking.useDHCP = lib.mkDefault true;
  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
