{
  config,
  ...
}:
let
  ifTheyExist = groups: builtins.filter (group: builtins.hasAttr group config.users.groups) groups;
  keys = (import ../keys.nix).users;
in
{
  age.secrets."password-hash".file = ../secrets/password-hash;

  users.users.dan = {
    isNormalUser = true;
    # initialPassword = "dan";
    hashedPasswordFile = config.age.secrets."password-hash".path;
    createHome = true;
    extraGroups = ifTheyExist [
      "networkmanager"
      "wheel"
      "docker"
      "podman"
      "libvirtd"
      "wireshark"
      "dialout"
    ];
    openssh.authorizedKeys.keys = keys;
  };

  nix.settings.trusted-users = [
    "dan"
    "@wheel"
  ];
}
