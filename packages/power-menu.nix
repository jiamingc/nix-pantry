{
  writeShellApplication,
  fuzzel,
  systemd,
}:
writeShellApplication {
  name = "power-menu";
  runtimeInputs = [
    fuzzel
    systemd
  ];
  text = ''
    case "$(
    fuzzel --dmenu --prompt="Power Menu> " << EOF
    sleep
    lock
    logout
    reboot
    shutdown
    EOF
    )" in
      sleep) systemctl sleep;;
      lock) loginctl lock-session;;
      logout) loginctl terminate-user $UID;;
      reboot) reboot;;
      shutdown) shutdown 0;;
    esac
  '';
}
