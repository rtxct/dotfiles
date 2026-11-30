{ pkgs, ... }:
{
  # Git
  programs.git = {
    enable = true;
    settings.user.name = "Rafael Teixeira";
    settings.user.email = "rafael.txct@gmail.com";
    settings.core.editor = "nvim";
  };
}
