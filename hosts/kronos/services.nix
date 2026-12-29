{
  services.qemuGuest.enable = true;

  services.fail2ban.enable = true;

  services.tailscale = {
    enable = true;
    useRoutingFeatures = "server";
  };
}
