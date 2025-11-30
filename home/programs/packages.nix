{
  pkgs,
  pkgs-stable,
  pkgs-xr,
  ...
}: {
  fonts.fontconfig.enable = true;
  home.packages =
    (with pkgs; [
      # 25.05
      neovim
      ghostty
      fastfetch
      tree
      gh
      wl-clipboard
      btop
      tmux
      nerd-fonts._3270
      kitty
    ])
    ++ (with pkgs-stable; [
      # stable 25.05
    ])
    ++ (with pkgs-xr; [
      # nixpkgs-xr
    ]);
}

