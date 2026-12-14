{ pkgs, ... }:
{
  programs.nix-ld = {
    libraries = with pkgs; [
      wayland
      libxkbcommon
      vulkan-loader
      libpulseaudio
    ];
  };
}
