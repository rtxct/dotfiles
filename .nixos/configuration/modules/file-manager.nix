{ config, pkgs, inputs, ... }:
let
  strata = inputs.strata.packages.${pkgs.stdenv.hostPlatform.system}.default;
in
{
  xdg.portal = {
      enable = true;
      extraPortals = [ strata.fileChooserPortal ];
      config = {
        niri."org.freedesktop.impl.portal.FileChooser" = [ "strata" "gtk" ];
        common."org.freedesktop.impl.portal.FileChooser" = [ "strata" "gtk" ];
    };
  };

  services.dbus.packages = [ strata.fileManagerService ];
}
