{ ... }:
{
  virtualisation.docker = {
    enable = true;

    daemon.settings = {
      experimental = true;

      dns = [
        "1.1.1.1"
        "8.8.8.8"
      ];

      log-driver = "journald";
    };
  };
}
