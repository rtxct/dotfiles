{ config, pkgs, ... }:
{
  # Directories
  xdg.userDirs = {
    enable = true;
    createDirectories = true;

    download = "${config.home.homeDirectory}/downloads";
    documents = "${config.home.homeDirectory}/documents";

    desktop = null;
    music = null;
    pictures = null;
    publicShare = null;
    templates = null;
    videos = null;
  };

  # Mime apps
  xdg.mimeApps = {
    enable = true;

    defaultApplications = {
      # PDFs
      "application/pdf" = [ "org.pwmt.zathura.desktop" ];

      # Images
      "image/jpeg" = [ "imv.desktop" ];
      "image/png" = [ "imv.desktop" ];
      "image/webp" = [ "imv.desktop" ];

      # Desktop
      "text/html" = [ "zen-beta.desktop" ];
      "application/xhtml+xml" = [ "zen-beta.desktop" ];
      "x-scheme-handler/http" = [ "zen-beta.desktop" ];
      "x-scheme-handler/https" = [ "zen-beta.desktop" ];
      "x-scheme-handler/about" = [ "zen-beta.desktop" ];
      "x-scheme-handler/unknown" = [ "zen-beta.desktop" ];

      # Video / Audio
      "video/mp4" = [ "mpv.desktop" ];
      "audio/mpeg" = [ "mpv.desktop" ];

      # File Manager
      "inode/directory" = [ "io.github.lgse.Strata.desktop" ];
    };
  };

  xdg.configFile."mimeapps.list".force = true;

  # Git
  programs.git = {
    enable = true;

    package = pkgs.git.override {
      withLibsecret = true;
    };

    settings = {
      core.editor = "nvim";

      user.name = "Rafael Teixeira";
      user.email = "rafael.txct@gmail.com";

      credential.helper = "libsecret";
    };
  };
}
