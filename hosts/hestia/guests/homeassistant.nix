{ config, ... }:
let
  domain = config.globals.domains.homeassistant;
in
{
  virtualisation.oci-containers = {
    backend = "podman";
    containers.homeassistant = {
      volumes = [ "home-assistant:/config" ];
      environment.TZ = "Europe/Berlin";
      # Note: The image will not be updated on rebuilds, unless the version label changes
      image = "ghcr.io/home-assistant/home-assistant:stable";
      extraOptions = [
        # Use the host network namespace for all sockets
        "--network=host"
        # Pass devices into the container, so Home Assistant can discover and make use of them
        # "--device="
      ];
    };
  };

  services.openthread-border-router = {
    enable = true;
    backboneInterfaces = [ "wlp2s0" ];
    # logLevel = "notice"; controls the log levels

    radio = {
      device = "/dev/serial/by-id/usb-SONOFF_SONOFF_Dongle_Plus_MG24_802ce38967a1ef11b153946661ce3355-if00-port0";
      baudRate = 115200; # This and flow control are hardware dependant
      flowControl = false; # check your device's documentation
    };

    rest = {
      # listenAddress = "::"; # Defaults to 127.0.0.1

      # It is recommended to use port 8081 as some web UI features do not work
      # with a different port
      # listenPort = 8081;
    };

    web = {
      enable = true; # enables the basic web interface
      # listenAddress = "::"; # defaults to 127.0.0.1
      # listenPort = 58082;   # this port can be altered freely
    };
  };

  services.matterjs-server = {
    enable = true;
    openFirewall = true;
  };

  services.avahi = {
    enable = true;
    openFirewall = true;
  };

  services.caddy = {
    virtualHosts."${domain}".extraConfig = ''
      reverse_proxy http://localhost:8123
    '';
  };

}
