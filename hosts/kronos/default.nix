{ inputs, modulesPath, ... }:
{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
    inputs.disko.nixosModules.default
    ./disko.nix
    ./hardware-configuration.nix
    ../../users/backup.nix
    ../../users/dan.nix
    ../common/nix.nix
    ../common/server-ssh.nix
    ../../modules/caddy.nix
    ../../modules/podman.nix
    ./guests/forgejo.nix
    ./guests/glance
    ./guests/paperless.nix
    ./guests/pocket-id.nix
    ./guests/linkding.nix
    ./guests/actualbudget.nix
    ./guests/beszel-hub.nix
    ../common/beszel-agent.nix

    ./settings.nix
    ./packages.nix
    ./services.nix
  ];
}
