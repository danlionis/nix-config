{ pkgs, ... }:
let
  keys = (import ../keys.nix).users;
in
{
  users.users.deployer = {
    isNormalUser = false;
    isSystemUser = true;
    group = "wheel";
    description = "Deployment User";
    openssh.authorizedKeys.keys = keys;
  };
}
