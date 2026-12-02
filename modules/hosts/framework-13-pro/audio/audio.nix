{
  ...
}:
{
  flake.modules.nixos.framework-13-pro =
    { pkgs, ... }:
    let
      presetName = "FW13SpeakersV2-Loudness";
      presetFile = ./etc/${presetName}.json;

      outputDevice = "alsa_output.pci-0000_00_1f.3.analog-stereo";
      outputRoute = "Speakers";
    in
    {
      systemd.user.services.easyeffects = {
        description = "EasyEffects audio effects service";
        wantedBy = [ "default.target" ];
        after = [ "pipewire.service" ];
        restartTriggers = [ presetFile ];

        environment.QT_QPA_PLATFORM = "offscreen";

        serviceConfig = {
          ExecStart = "${pkgs.easyeffects}/bin/easyeffects --service-mode --hide-window";
          Restart = "on-failure";
        };
      };

      hjem.users.norbertbatiuk = {
        packages = [ pkgs.easyeffects ];

        # Profile created by stirlingsilver
        # https://github.com/stirlingsilver/fw13pro-customizations/blob/main/FW13SpeakersV2-Loudness.json
        xdg.data.files = {
          "easyeffects/output/${presetName}.json".source = presetFile;

          "easyeffects/autoload/output/${outputDevice}:${outputRoute}.json".source =
            (pkgs.formats.json { }).generate "easyeffects-autoload-output.json"
              {
                device = outputDevice;
                device-description = "Built-in Audio Analog Stereo";
                device-profile = outputRoute;
                preset-name = presetName;
              };
        };
      };
    };
}
