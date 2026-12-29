{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Development
    gcc
    gnumake
    uv

    # Desktop
    unstable.anki
    brave
    brightnessctl
    cheese
    firefox
    kitty
    libreoffice
    obsidian
    ungoogled-chromium
    zotero

    # Utilities
    chezmoi
    eduvpn-client
    jc
    openssl
    pkg-config
    rclone
    rsync
  ];

  programs.chromium = {
    enable = true;
    extensions = [
      "nngceckbapebfimnlniiiahkandclblb" # bitwarden
      "mnjggcdmjocbbbhaepdhchncahnbgone" # sponsorblock
      "abocjojdmemdpiffeadpdnicnlhcndcg" # SocialFocus
      "ffekmfclcdnahgaeagcmdcnbgkcjhfld" # StereoToMono
    ];
  };

  programs.command-not-found.enable = false;
  programs.nix-index.enable = true;
}
