{ lib, pkgs, ... }:

{
  programs._1password.enable = true;

  services.gnome.gnome-keyring.enable = true;
  security.pam.services.login.enableGnomeKeyring = true;

  programs._1password-gui = {
    enable = true;
    polkitPolicyOwners = [ "rtxct" ];
  };

  environment.systemPackages = [
    pkgs.libsecret

    (lib.hiPrio (pkgs.runCommand "1password-wayland-desktop" {} ''
      mkdir -p $out/share/applications

      substitute ${pkgs._1password-gui}/share/applications/1password.desktop \
        $out/share/applications/1password.desktop \
        --replace-fail \
          "Exec=1password" \
          "Exec=1password --ozone-platform=wayland"
    ''))
  ];

  environment.etc."1password/custom_allowed_browsers" = {
    text = ''
      zen-beta
      vivaldi-bin
      wavebox
    '';
    mode = "0644";
  };
}
