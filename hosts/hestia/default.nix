{
  imports = [
    ./hardware-configuration.nix
    ../../users/dan.nix
    ../common/nix.nix
    ../common/server-ssh.nix
    ../../modules/podman.nix
    ../../modules/caddy.nix
    ./guests/homeassistant.nix

    ./settings.nix
    ./packages.nix
    ./services.nix
  ];
}
