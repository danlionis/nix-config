{ inputs, modulesPath, ... }:
{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
    inputs.disko.nixosModules.default
    ./hardware-configuration.nix
    ./disko.nix
    ../../users/dan.nix
    ../common/nix.nix
    ../../modules/docker.nix

    ./settings.nix
    ./packages.nix
    ./services.nix
    ./overrides.nix
  ];
}
