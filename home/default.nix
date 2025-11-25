{...}: {
  imports = [
    ./programs/git.nix
    ./programs/packages.nix
  ];

  home.stateVersion = "25.05";
}
