{
  config,
  pkgs,
  lib,
  ...
}:
{
  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      warn-dirty = false;
    };
  };

  programs = {
    home-manager.enable = true;
    git.enable = true;
  };

  home = {
    username = lib.mkDefault "dan";
    homeDirectory =
      if pkgs.stdenv.hostPlatform.isDarwin then
        "/Users/${config.home.username}"
      else
        "/home/${config.home.username}";
    sessionVariables = {
      FLAKE = "$HOME/nix-config";
    };
    packages = [ ];
  };
}
