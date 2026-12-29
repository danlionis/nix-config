{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    btop
    vim
    wget
  ];
}
