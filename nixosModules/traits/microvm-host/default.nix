{ inputs }:
{
  config,
  pkgs,
  lib,
  ...
}:
{
  imports = [
    inputs.microvm.nixosModules.host
  ];

  microvm = {
    host = {
      useNotifySockets = true;
    };
  };

  home-manager.users.primary.programs.ssh.settings = lib.mapAttrs' (
    vmName: vmSettings:
    let
      vmConfig = vmSettings.config.config;
      vsockCid = vmConfig.microvm.vsock.cid;
    in
    lib.nameValuePair "microvm-${vmName}" {
      proxycommand = "${pkgs.systemd}/lib/systemd/systemd-ssh-proxy vsock/${toString vsockCid} %p";
      proxyusefdpass = true;
      checkhostip = false;
      stricthostkeychecking = false;
      userknownhostsfile = "/dev/null";
    }
  ) config.microvm.vms;

}
