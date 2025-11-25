{
  pkgs,
  pkgs-stable,
  pkgs-xr,
  ...
}: {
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
    ])
    ++ (with pkgs-stable; [
      # stable 25.05
    ])
    ++ (with pkgs-xr; [
      # nixpkgs-xr
    ]);
}

