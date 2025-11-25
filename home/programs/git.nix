{...}: {
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "Siokonbu966";
        email = "167207736+N-Siokonbu@users.noreply.github.com";
      };
      init = {
        defaultBranch = "main";
      };
    };
  };
}

