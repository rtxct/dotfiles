{ lib, pkgs, ... }:

let
  telegram = pkgs.telegram-desktop;
  whatsapp = pkgs.whatsapp-electron;

  whatsappWaylandDesktop = pkgs.runCommand "whatsapp-electron-wayland-desktop" {} ''
    mkdir -p $out/share/applications

    substitute ${whatsapp}/share/applications/com.github.dagmoller.whatsapp-electron.desktop \
      $out/share/applications/com.github.dagmoller.whatsapp-electron.desktop \
      --replace-fail \
        "Exec=whatsapp-electron" \
        "Exec=whatsapp-electron --ozone-platform=wayland"
  '';
in
{
  environment.systemPackages = [
    telegram

    whatsapp
    (lib.hiPrio whatsappWaylandDesktop)
  ];
}
