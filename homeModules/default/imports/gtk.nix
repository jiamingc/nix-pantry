{ ... }: {
  gtk = {
    gtk3 = {
      extraConfig = {
        gtk-application-prefer-dark-theme = true;
        gtk-enable-primary-paste = false;
      };
    };
  };
}
