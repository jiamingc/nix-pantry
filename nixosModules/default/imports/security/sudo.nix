{ ... }:
{
  security.sudo = {
    wheelNeedsPassword = false;
    execWheelOnly = true;
    extraConfig = ''
      Defaults lecture = never
    '';
  };
}
