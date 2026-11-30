{ pkgs, ... }:
{
  home.username = "rtxct";
  home.homeDirectory = "/home/rtxct";

  imports = [
    ./home-config.nix

    ./modules/shell.nix
    ./modules/ide.nix
    ./modules/programming.nix
    ./modules/environment.nix
    ./modules/desktop.nix
  ];

  home.stateVersion = "26.05";
}
