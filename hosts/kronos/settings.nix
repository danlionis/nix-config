{ outputs, ... }:
{
  boot.loader.grub = {
    efiSupport = true;
    efiInstallAsRemovable = true;
  };

  nixpkgs.overlays = builtins.attrValues outputs.overlays;

  system.stateVersion = "24.11";
}
