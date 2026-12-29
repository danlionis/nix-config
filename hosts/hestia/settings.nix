{ outputs, ... }:
{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Berlin";

  nixpkgs.overlays = builtins.attrValues outputs.overlays;

  system.stateVersion = "26.05";
}
