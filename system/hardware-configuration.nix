{
  config,
  lib,
  pkgs,
  modulesPath,
  deviceConfig,
  ...
}:
{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  swapDevices = [];

  # Enables DHCP on each ethernet and wireless interface. In case of scripted networking
  # (the default) this is the recommended approach. When using systemd-networkd it's
  # still possible to use this option, but it's recommended to use it in conjunction
  # with explicit per-interface declarations with `networking.interfaces.<interface>.useDHCP`.
  networking.useDHCP = lib.mkDefault true;
  # networking.interfaces.enp2s0.useDHCP = lib.mkDefault true;
  # networking.interfaces.wlo1.useDHCP = lib.mkDefault true;

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
// {
  betsy = {
    boot = {
      initrd = {
        availableKernelModules = ["xhci_pci" "ahci" "usb_storage" "sd_mod" "rtsx_pci_sdmmc"];
        kernelModules = [];
      };
      kernelModules = ["kvm-amd"];
      extraModulePackages = [];
    };

    fileSystems = {
      "/" = {
        device = "/dev/disk/by-uuid/059f21e5-965a-4dd3-beae-67b1f4a307a4";
        fsType = "ext4";
      };
      "/boot" = {
        device = "/dev/disk/by-uuid/8A91-C10B";
        fsType = "vfat";
      };
    };
  };

  hank-old = {
    boot = {
      initrd = {
        availableKernelModules = ["nvme" "xhci_pci" "usbhid" "usb_storage" "sd_mod"];
        kernelModules = [];
        luks.devices."luks-a80c3025-edee-43ee-82fd-d51a0f95d427".device = "/dev/disk/by-uuid/a80c3025-edee-43ee-82fd-d51a0f95d427";
      };
      kernelModules = ["kvm-amd"];
      extraModulePackages = [];
    };

    fileSystems = {
      "/" = {
        device = "/dev/disk/by-uuid/a8b9d631-b91c-4caa-92ef-b72f891e6220";
        fsType = "ext4";
      };
      "/boot" = {
        device = "/dev/disk/by-uuid/4107-F01E";
        fsType = "vfat";
      };
    };
  };

  henrique = {
    boot = {
      initrd = {
        availableKernelModules = ["nvme" "xhci_pci" "usbhid" "usb_storage" "sd_mod"];
        kernelModules = [];
        luks.devices."luks-a80c3025-edee-43ee-82fd-d51a0f95d427".device = "/dev/disk/by-uuid/a80c3025-edee-43ee-82fd-d51a0f95d427";
      };
      kernelModules = ["kvm-amd"];
      extraModulePackages = [];
    };

    fileSystems = {
      "/" = {
        device = "/dev/disk/by-uuid/a8b9d631-b91c-4caa-92ef-b72f891e6220";
        fsType = "ext4";
      };
      "/boot" = {
        device = "/dev/disk/by-uuid/4107-F01E";
        fsType = "vfat";
      };
    };
  };

  hank = {
    boot = {
      initrd = {
        availableKernelModules = ["nvme" "xhci_pci" "usbhid" "usb_storage" "sd_mod"];
        kernelModules = [];
        # luks.devices."luks-a888eb87-1f03-44ca-a7d6-cd36ba622167".device = "/dev/disk/by-uuid/a888eb87-1f03-44ca-a7d6-cd36ba622167";
      };
      kernelModules = ["kvm-amd"];
      extraModulePackages = [];
    };

    fileSystems = {
      "/" = {
        device = "/dev/disk/by-uuid/da1b3c47-8d53-4999-ab91-9b19a84e2918";
        fsType = "ext4";
      };
      "/boot" = {
        device = "/dev/disk/by-uuid/B56E-C3AF";
        fsType = "vfat";
        options = ["fmask=0077" "dmask=0077"];
      };
    };

    swapDevices = [
      {device = "/dev/disk/by-uuid/1a66f76f-94c3-4805-8933-9b6ddb71d12a";}
    ];

    hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
  };

  olivia = {
    boot = {
      initrd = {
        availableKernelModules = ["nvme" "xhci_pci" "thunderbolt" "usb_storage" "usbhid" "sd_mod"];
        kernelModules = [];
        luks.devices."luks-93c69ac2-088b-42ea-a2c6-d3b83c6431b2".device = "/dev/disk/by-uuid/93c69ac2-088b-42ea-a2c6-d3b83c6431b2";
      };
      kernelModules = ["kvm-amd"];
      extraModulePackages = [];
    };

    fileSystems = {
      "/" = {
        device = "/dev/disk/by-uuid/fe9b12b6-0653-44d9-a400-f49c8a0ced95";
        fsType = "ext4";
      };
      "/boot" = {
        device = "/dev/disk/by-uuid/083D-9067";
        fsType = "vfat";
        options = ["fmask=0077" "dmask=0077"];
      };
    };
  };
}.${
  deviceConfig.name
}
