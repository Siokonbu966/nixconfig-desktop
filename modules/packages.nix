{ config, pkgs, ... }:

{
  # Flake
  nix.settings = {
    extra-experimental-features = [ "nix-command" "flakes" ];
  };

  # Install firefox.
  programs.firefox.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile.
  environment.systemPackages = with pkgs; [
    vim
    wget
  ];
}
