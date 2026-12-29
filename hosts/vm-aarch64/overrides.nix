{ lib, ... }:
{
  users.users.dan = {
    hashedPasswordFile = lib.mkForce null;
    password = "dan";
  };
}
