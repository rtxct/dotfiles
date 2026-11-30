{ config, pkgs, ... }:
{
  home.packages = with pkgs; [
    tmux
    starship

    fzf
    fd
    bat
    eza
    ranger
    curl
    wget
    gh
    unzip
    p7zip
    ripgrep
  ];

  home.file = {
    ".tmux.conf" = {
      source = config.lib.file.mkOutOfStoreSymlink "/home/rtxct/.dotfiles/.tmux.conf";
    };

    # Should already be installed by NixOS
    ".config/fish" = {
      source = config.lib.file.mkOutOfStoreSymlink "/home/rtxct/.dotfiles/config/fish";
    };

    ".config/starship.toml" = {
      source = config.lib.file.mkOutOfStoreSymlink "/home/rtxct/.dotfiles/config/starship.toml";
    };

    ".config/ranger" = {
      source = config.lib.file.mkOutOfStoreSymlink "/home/rtxct/.dotfiles/config/ranger";
    };
  };
}
