{...}: {
  imports = [
    ./programs/git.nix
    ./programs/packages.nix
  ];

  home.stateVerison = "25.05";
}
