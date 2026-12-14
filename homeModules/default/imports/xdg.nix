{ config, ... }: {
  xdg = {
    userDirs = {
      createDirectories = true;
      download = "${config.home.homeDirectory}/downloads";
      documents = "${config.home.homeDirectory}/documents";
      music = "${config.home.homeDirectory}/documents/music";
      pictures = "${config.home.homeDirectory}/documents/pictures";
      videos = "${config.home.homeDirectory}/documents/videos";
      projects = "${config.home.homeDirectory}/projects";
      desktop = null;
      publicShare = null;
      templates = null;
    };
    autostart.readOnly = true;
  };
}
