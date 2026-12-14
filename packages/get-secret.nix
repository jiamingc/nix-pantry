{
  writeShellApplication,
  libsecret,
  fuzzel,
}:
writeShellApplication {
  name = "get-secret";
  runtimeInputs = [
    libsecret
    fuzzel
  ];
  text = ''
    key="$1"
    secretAttributes=(application get-secret key "$key")
    if secret=$(secret-tool lookup "''${secretAttributes[@]}"); then
      echo -n "$secret"
      exit 0
    fi

    promptMessage="Secret for '$key': "
    if [[ -n "$WAYLAND_DISPLAY" ]]; then
      secretValue=$(fuzzel --dmenu --prompt-only="$promptMessage" --password --no-exit-on-keyboard-focus-loss)
    elif [[ -t 0 ]]; then
      read -ers -p "$promptMessage" secretValue 2>/dev/tty
    else
      >&2 echo "No way to prompt for input"
      exit 1
    fi

    echo -n "$secretValue" | tee >(secret-tool store --label="get-secret: $key" "''${secretAttributes[@]}")
  '';
}
