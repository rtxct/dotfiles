{ pkgs, lib, inputs, ... }:

{
  programs.mise = {
    enable = true;
    enableFishIntegration = true;
  };

  home.packages = with pkgs; [
    (python3.withPackages (ps: [ ps.dbus-python ps.pygobject3 ]))
    rustc
    gcc

    cargo
    gnumake

    kubectl
    minikube

    inputs.antigravity-nix.packages.x86_64-linux.google-antigravity-cli
  ];
}
