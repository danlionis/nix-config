{
  users.users.dan.name = "lionis";

  # Required by Zotero until its Firefox ESR dependency is updated.
  nixpkgs.config.permittedInsecurePackages = [
    "firefox-esr-140-bin-unwrapped-140.17.0esr"
  ];
}
