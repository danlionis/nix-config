{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    git
    bindfs
  ];

  programs.command-not-found.enable = false;
  programs.nix-index = {
    enable = true;
    enableFishIntegration = true;
  };
}
