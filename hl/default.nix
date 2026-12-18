{
  config,
  lib,
  ...
}: let
  cfg = config.nixland;
in {
  options.nixland = {
    enable = lib.mkEnableOption "Hyprland config";
    profile = lib.mkOption {
      type = lib.types.enum ["desktop" "laptop"];
      default = "desktop";
    };

    repository = lib.mkOption {
      type = lib.types.str;
      default = "${config.home.homeDirectory}/nixland";
      description = "Local path to the nixland repository";
    };
  };

  config = lib.mkIf cfg.enable {
    xdg.configFile."hypr".source =
      config.lib.file.mkOutOfStoreSymlink
      "${cfg.repository}/hl/${cfg.profile}";
  };
}
