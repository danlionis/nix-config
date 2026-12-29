{ inputs, ... }:
{
  imports = [
    inputs.disko.nixosModules.default
    inputs.impermanence.nixosModules.impermanence
    ./hardware-configuration.nix
    ./impermanence.nix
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
    ../../modules/hyprland.nix
    ../../modules/gaming.nix
    ../../modules/localsend.nix

    ./backup.nix
    ../../modules/openrgb.nix
    ../../modules/podman.nix
    ../../modules/docker.nix
    ../../modules/printing.nix
    ../../modules/sound.nix
    ../../modules/tailscale.nix
    ./guests/ollama.nix
    ../common/beszel-agent.nix

    ./settings.nix
    ./packages.nix
    ./services.nix
    ./overrides.nix
  ];
}
