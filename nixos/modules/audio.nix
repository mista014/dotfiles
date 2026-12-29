{ pkgs, ... }:

let
  eqFile = pkgs.writeText "config.txt" ''
    Preamp: -4.2 dB
    Filter 1: ON LSC Fc 105 Hz Gain 5.7 dB Q 0.70
    Filter 2: ON PK Fc 6379 Hz Gain 4.2 dB Q 1.73
    Filter 3: ON PK Fc 55 Hz Gain -5.0 dB Q 0.40
    Filter 4: ON PK Fc 1998 Hz Gain -3.6 dB Q 1.78
    Filter 5: ON PK Fc 3496 Hz Gain 2.8 dB Q 2.49
    Filter 6: ON HSC Fc 10000 Hz Gain -1.8 dB Q 0.70
    Filter 7: ON PK Fc 655 Hz Gain 1.5 dB Q 0.95
    Filter 8: ON PK Fc 198 Hz Gain -0.6 dB Q 1.23
    Filter 9: ON PK Fc 1276 Hz Gain -1.1 dB Q 2.31
    Filter 10: ON PK Fc 8439 Hz Gain 1.3 dB Q 5.97
  '';
in
{
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    pulse.enable = true;
    alsa.enable = true;
    extraConfig.pipewire = {
      "99-parametric-eq" = {
        "context.modules" = [
          {
            name = "libpipewire-module-parametric-equalizer";
            args = {
              "remote.name" = "pipewire-0";
              "equalizer.filepath" = "${eqFile}";
              "equalizer.description" = "Parametric EQ Sink";
              "audio.channels" = 2;
              "audio.position" = [
                "FL"
                "FR"
              ];
              "capture.props" = {
                "node.name" = "Parametric EQ Input";
              };
              "playback.props" = {
                "node.name" = "Parametric EQ Output";
              };
            };
          }
        ];
      };
    };
  };
}
