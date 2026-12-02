{
  pkgs,
  config,
  lib,
  ...
}: let
  cfg = config.custom.gaming.launchers;
in {
  options.custom.gaming.launchers = {
    enable = lib.mkEnableOption "Gaming launchers";
  };

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      heroic
      satisfactorymodmanager
      (prismlauncher.override {
        jdks = [
          jdk8
          jdk17
          jdk21
          jdk25
        ];
        additionalLibs = [
          libXcursor
          libGL
          vulkan-loader
          glfw
          openal
        ];
      })
      xclicker
    ];
  };
}
