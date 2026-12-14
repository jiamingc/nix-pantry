{ ... }:
{
  programs.direnv = {
    config = {
      global = {
        strict_env = true;
      };
    };
    nix-direnv.enable = true;
    stdlib = ''
      layout_uv() {
        if [[ ! -d ".venv" ]]; then
          log_status "No virtual environment exists. Executing \`uv venv\` to create one."
          uv venv
        fi

        if [[ -d ".venv" ]]; then
          VIRTUAL_ENV="$(pwd)/.venv"
        fi

        if [ -d ".venv/bin" ]; then
          PATH_add .venv/bin
        fi

        export VIRTUAL_ENV
      }
    '';
  };
}
