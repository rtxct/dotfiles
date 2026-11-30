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
    maven
    gnumake

    kubectl
    minikube

    inputs.antigravity-nix.packages.x86_64-linux.google-antigravity-cli
    openssl
  ];

  home.file = {
    ".jdks/openjdk-11".source = pkgs.jdk11;
    ".jdks/openjdk-17".source = pkgs.jdk17;
    ".jdks/openjdk-21".source = pkgs.jdk21;
    ".jdks/openjdk-25".source = pkgs.jdk25;
  };

  programs.java = {
    enable = true;
    package = pkgs.jdk21;
  };
}
