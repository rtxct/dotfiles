{ pkgs, ... }:
{
  home.packages = with pkgs; [
    openvpn

    libvirt
    qemu_kvm
    virt-viewer
  ];
}
