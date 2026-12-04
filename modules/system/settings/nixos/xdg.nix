{
  flake.modules.nixos.xdg =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        xdg-utils
        xdg-user-dirs
      ];

      hjem.users.norbertbatiuk.xdg.mime-apps.default-applications = {
        "inode/directory" = "dev.noctalia.luciole.desktop";

        "text/html" = "firefox.desktop";
        "x-scheme-handler/http" = "firefox.desktop";
        "x-scheme-handler/https" = "firefox.desktop";
        "application/pdf" = "firefox.desktop";

        "x-scheme-handler/mailto" = "thunderbird.desktop";
      };
    };
}
