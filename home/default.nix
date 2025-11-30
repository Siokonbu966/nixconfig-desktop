{...}: {
  imports = [
    ./programs/git.nix
    ./programs/packages.nix
    ./programs/configs.nix
  ];

  home.stateVersion = "25.05";
}
