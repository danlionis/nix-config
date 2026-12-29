{ config, pkgs, ... }:
{
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 30;

  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.networkmanager.enable = true;

  # https://nixos.wiki/wiki/WireGuard#Setting_up_WireGuard_with_NetworkManager
  networking.firewall.checkReversePath = "loose";

  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      intel-media-driver
      vpl-gpu-rt
    ];
  };

  security.pam.services.sudo.fprintAuth = true;
  security.pam.services.login.fprintAuth = false;
  security.pam.services.login.enableGnomeKeyring = true;

  # Hardware-specific support for Intel MIPI / IPU6 cameras
  hardware.ipu6 = {
    enable = true;
    # Uses the specific platform pipeline for Lunar Lake / Arrow Lake (Gen 13)
    platform = "ipu6epmtl";
  };

  boot.extraModulePackages = [ config.boot.kernelPackages.v4l2loopback ];
  boot.kernelModules = [ "v4l2loopback" ];

  hardware.logitech.wireless.enable = true;
  hardware.logitech.wireless.enableGraphical = true;

  system.stateVersion = "26.05";
}
