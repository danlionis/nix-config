{ config, lib, ... }:
{
  boot.loader.grub = {
    efiSupport = true;
    efiInstallAsRemovable = true;
  };

  fileSystems = {
    "/mnt/utm" = {
      fsType = "9p";
      device = "share";
      options = [
        "trans=virtio"
        "version=9p2000.L"
        "rw"
        "_netdev"
        "nofail"
        "auto 0 0"
      ];
    };
    "/mnt/utm-user" = {
      fsType = "fuse.bindfs";
      device = "/mnt/utm";
      depends = [ "/mnt/utm" ];
      options = [
        "map=501/1000:@20/@100"
        "nofail"
      ];
    };
  };

  security.sudo.wheelNeedsPassword = false;

  age.identityPaths = lib.mkDefault [ "${config.users.users.dan.home}/.ssh/id_ed25519" ]; # https://github.com/ryantm/agenix/issues/45

  system.stateVersion = "24.11";
}
