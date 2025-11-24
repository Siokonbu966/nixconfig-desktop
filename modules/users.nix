{ config, pkgs, ... }:

{
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.crocus = {
    isNormalUser = true;
    description = "crocus";
    extraGroups = [ "networkmanager" "wheel" ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPSj5x9sSTQURlmULFjTKzxf8+lJ+OxfNxEmoCKfsblJ crocus@Mac-mini.local"
    ];
    packages = with pkgs; [
    #  thunderbird
    ];
  };
}
