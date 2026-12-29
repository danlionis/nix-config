{ config, ... }:
{
  services.flatpak.enable = true;

  services.ratbagd.enable = true; # service for piper (gaming mouse)

  services.openssh = {
    enable = true;
    hostKeys = [
      {
        path = "/persist/etc/ssh/ssh_host_ed25519_key";
        type = "ed25519";
      }
    ];
  };

  services.devmon.enable = true;

  services.beszel.agent.environment = {
    HUB_URL = "https://${config.globals.domains.beszel}";
    GPU_COLLECTOR = "amd_sysfs";
  };
}
