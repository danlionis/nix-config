{ inputs, ... }:
{
  imports = [
    inputs.nixos-hardware.nixosModules.lenovo-thinkpad-x1-13th-gen
    inputs.disko.nixosModules.default
    ./hardware-configuration.nix
    ./disko.nix
    ../../users/dan.nix
    ../common/desktop-settings.nix
    ../common/nix.nix

    ../../modules/niri.nix
    ../../modules/fonts.nix
    ../../modules/terminal.nix
    ../../modules/wireshark.nix
    ../../modules/yubikey.nix
    ../../modules/japanese.nix

    ../../modules/bentopdf.nix
    ../../modules/podman.nix
    ../../modules/printing.nix
    ../../modules/sound.nix
    ../../modules/tailscale.nix
    ../common/beszel-agent.nix

    ./settings.nix
    ./packages.nix
    ./services.nix
    ./overrides.nix
  ];
}
