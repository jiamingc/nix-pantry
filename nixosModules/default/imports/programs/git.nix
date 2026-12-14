{ ... }: {
  programs.git = {
    config = {
      init = {
        defaultBranch = "main";
      };
      fetch = {
        prune = true;
        pruneTags = true;
      };
      pull = {
        rebase = true;
      };
      rebase = {
        autoSquash = true;
        updateRefs = true;
        autoStash = true;
      };
      merge = {
        conflictstyle = "zdiff3";
      };
      commit = {
        verbose = true;
      };
      push = {
        autoSetupRemote = true;
        followTags = true;
      };
      branch = {
        sort = "-committerdate";
      };
      column = {
        ui = "auto";
      };
      diff = {
        algorithm = "histogram";
        mnemonicPrefix = true;
        colorMoved = "default";
      };
      help = {
        autoCorrect = "prompt";
      };
    };
  };
}
