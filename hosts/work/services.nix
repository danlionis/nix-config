{ config, pkgs, ... }:
{
  services.beszel.agent.environment.HUB_URL = "https://${config.globals.domains.beszel}";

  services.flatpak.enable = true;

  services.openssh = {
    enable = true;
    hostKeys = [
      {
        path = "/etc/ssh/ssh_host_ed25519_key";
        type = "ed25519";
      }
    ];
  };

  services.devmon.enable = true;

  services.thermald.enable = true;

  services.auto-cpufreq = {
    enable = true;
    settings = {
      battery = {
        governor = "powersave";
        turbo = "never";
      };
      charger = {
        governor = "performance";
        turbo = "auto";
      };
    };
  };

  services.fprintd.enable = true;

  services.logind.settings.Login = {
    HandleLidSwitch = "suspend";
    HandleLidSwitchExternalPower = "lock";
    HandleLidSwitchDocked = "ignore";
  };

  services.hardware.bolt.enable = true;

  services.fwupd.enable = true;

  services.pcscd = {
    enable = true;
    plugins = [
      pkgs.ccid
      pkgs.pcsc-cyberjack
    ];
  };

  services.udev.extraRules = ''
    SUBSYSTEM=="usb", ATTR{idVendor}=="0c4b", ATTR{idProduct}=="0501", MODE="0660", GROUP="pcscd"
  '';
}
