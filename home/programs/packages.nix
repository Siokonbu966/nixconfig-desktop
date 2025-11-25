{
  pkgs,
  pkgs-stable,
  pkgs-xr,
  ...
}: {
  home.packages =
    (with pkgs; [
      # 25.05
      nvim
      ghostty
      fastfetch
      tree
      obsidian
      gh
      wl-clipboard
    ])
    ++ (with pkgs-stable; [
      # stable 25.05
    ])
    ++ (with pkgs-xr; [
      # nixpkgs-xr
    ]);
}

