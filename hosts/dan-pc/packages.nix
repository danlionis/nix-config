{ pkgs, ... }:
{
  environment.shells = with pkgs; [ fish ];

  environment.systemPackages = with pkgs; [
    # Development
    beautysh
    gcc
    gnumake
    pyright
    python3
    ruff

    # Desktop
    anki
    brave
    brightnessctl
    firefox
    gimp
    google-chrome
    inkscape
    kitty
    libreoffice
    obsidian
    piper
    ungoogled-chromium
    zotero

    # Utilities
    chezmoi
    jc
    openssl
    pkg-config
    rocmPackages.rocm-smi
    (callPackage ../../packages/whispertube { })
  ];

  programs.chromium = {
    enable = true;
    extensions = [
      "nngceckbapebfimnlniiiahkandclblb" # bitwarden
      "mnjggcdmjocbbbhaepdhchncahnbgone" # sponsorblock
      "abocjojdmemdpiffeadpdnicnlhcndcg" # SocialFocus
      "likgccmbimhjbgkjambclfkhldnlhbnn" # Yomitan
      "ffekmfclcdnahgaeagcmdcnbgkcjhfld" # StereoToMono
    ];
  };

  modules.gaming.enable = true;

  programs.command-not-found.enable = false;
  programs.nix-index = {
    enable = true;
    enableFishIntegration = true;
  };

  programs.ausweisapp = {
    enable = true;
    openFirewall = true;
  };
}
