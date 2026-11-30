{ config, pkgs, ... }:
{
  home.packages = with pkgs; [
    neovim
    tree-sitter

    jetbrains.idea
  ];

  home.file = {
    ".vimrc" = {
      source = config.lib.file.mkOutOfStoreSymlink "/home/rtxct/.dotfiles/.vimrc";
    };

    # Should already be installed by NixOS
    ".config/vim" = {
      source = config.lib.file.mkOutOfStoreSymlink "/home/rtxct/.dotfiles/config/vim";
    };

    ".config/nvim" = {
      source = config.lib.file.mkOutOfStoreSymlink "/home/rtxct/.nvim-config";
    };
  };
}
