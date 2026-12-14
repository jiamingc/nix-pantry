{ writeShellApplication, foot }:
writeShellApplication {
  name = "godot-nvim-open";
  runtimeInputs = [
    foot
  ];
  text = ''
    project="$1"
    file="$2"

    serverSocket="$project/.godot/nvim-server.sock"

    if [ -S "$serverSocket" ]; then
      nvim --server "$serverSocket" --remote "$file"
      # nvim --server "$serverSocket" --remote-send "call cursor(...)"
    else
      exec foot -- nvim --listen "$serverSocket" -- "$file"
    fi
  '';
}
