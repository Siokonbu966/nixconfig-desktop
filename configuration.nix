{ config, pkgs, ... }:

{
  imports =
    [ 
      # Hardware scan results
      ./hardware-configuration.nix
      
      # Split modules
      ./modules/boot.nix
      ./modules/networking.nix
      ./modules/i18n.nix
      ./modules/desktop.nix
      ./modules/users.nix
      ./modules/packages.nix
    ];

  nix.settings.experimental-features = ["nix-command" "flakes"];

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken.
  system.stateVersion = "25.05";
}
