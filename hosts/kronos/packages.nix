{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    atuin
    carapace
    fd
    git
    neovim
    nushell
    starship
    yazi
    zoxide
  ];
}
