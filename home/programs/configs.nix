{ my-dotfiles, ...}:

{
  xdg.configFile."nvim".source = "${my-dotfiles}/nvim";
  xdg.configFile."kitty".source = "${my-dotfiles}/kitty";
  xdg.configFile."fastfetch".source = "${my-dotfiles}/fastfetch";
}
