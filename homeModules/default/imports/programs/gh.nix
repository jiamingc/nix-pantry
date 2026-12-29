{ ... }: {
  programs.gh = {
    settings = {
      git_protocol = "ssh";
      prefer_editor_prompt = "enabled";
      color_labels = "enabled";
      telemetry = "disabled";
    };
  };
}
