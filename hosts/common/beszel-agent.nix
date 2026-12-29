{ config, ... }:
let
  secret = "beszel/${config.node.name}";
in
{
  age.secrets.${secret} = {
    file = ../../secrets + "/${secret}";
    owner = "beszel-agent";
  };

  services.beszel.agent = {
    enable = true;
    environment = {
      KEY = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILgW+3PIPOUf3vhjEimo0xOcJV0UlyTBPlZsfo7N2qge";
      TOKEN_FILE = config.age.secrets.${secret}.path;
    };
  };
}
