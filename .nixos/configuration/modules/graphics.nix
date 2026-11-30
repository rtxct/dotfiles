{ pkgs, ... }:
{
  hardware.graphics.enable = true;

  virtualisation.libvirtd.enable = true;
  environment.sessionVariables.LIBVIRT_DEFAULT_URI = "qemu:///system";
}
