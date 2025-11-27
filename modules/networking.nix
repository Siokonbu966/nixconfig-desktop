{ config, pkgs, ... }:

{
  networking.hostName = "nixos"; # Define your hostname.
  
  # Enable networking
  networking.networkmanager.enable = true;

  # Network setting
  networking.interfaces.enp3s0 = {
    ipv4.addresses = [{
      address = "192.168.0.15";
      prefixLength = 24;
    }];
  };
  
  networking.nameservers = [ "192.168.0.1" "8.8.8.8"];
  # Enable the OpenSSH daemon.
  services.openssh.enable = true;
}
