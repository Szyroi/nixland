{
  config,
  lib,
  ...
}: let
  cfg = config.programs.nixland;

  configPath = "${cfg.configDir}/${cfg.config}";
in {
  options.programs.nixland = {
    enable = lib.mkEnableOption "Nixland Hyprland configuration manager";

    config = lib.mkOption {
      type = lib.types.str;
      default = "desktop";
      description = ''
        Name of the Hyprland configuration to use from the configs directory.
      '';
    };

    configDir = lib.mkOption {
      type = lib.types.str;
      default = "${config.home.homeDirectory}/nixland/configs";
      description = ''
        Directory containing the individual Hyprland configurations.
      '';
    };
  };

  config = lib.mkIf cfg.enable {
    xdg.configFile."hypr".source =
      config.lib.file.mkOutOfStoreSymlink configPath;
  };
}
