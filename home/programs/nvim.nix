{ my-dotfiles, ...}:

{
  xdg.configFile."nvim".source = "${my-dotfiles}/nvim";
}
