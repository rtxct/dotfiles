{ config, pkgs, lib, inputs, ... }:
{
  home.packages = with pkgs; [
    # Environment
    inputs.zen-browser.packages."${pkgs.stdenv.hostPlatform.system}".default
    inputs.strata.packages.${pkgs.stdenv.hostPlatform.system}.default
    kitty
    quickshell
    awww

    # Dependencies
    pciutils
    procps
    gawk
    coreutils
    libnotify

    cava
    playerctl
    wlsunset
    cliphist
    wl-clipboard
    grim
    slurp
    satty
    hyprpicker
    wayfreeze
    brightnessctl
  ];

  home.file = {
    ".config/kitty" = {
      source = config.lib.file.mkOutOfStoreSymlink "/home/rtxct/.dotfiles/config/kitty";
    };

    ".config/niri" = {
      source = config.lib.file.mkOutOfStoreSymlink "/home/rtxct/.dotfiles/config/niri";
    };

    ".config/quickshell" = {
      source = config.lib.file.mkOutOfStoreSymlink "/home/rtxct/.shell";
    };
  };

  home.pointerCursor = {
    enable = true;
    package = pkgs.vimix-cursors;
    name = "Vimix-white-cursors";
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };
}

