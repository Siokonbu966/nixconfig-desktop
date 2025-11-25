{...}: {
  imports = [
    ./programs/git.nix
    ./programs/packages.nix
    ./programs/nvim.nix
  ];

  home.stateVersion = "25.05";
}
