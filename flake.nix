{
  description = "Nixland - Manage multiple Hyprland Lua configurations";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = {self, ...}: {
    homeManagerModules.default = import ./modules/home-manager.nix;
  };
}
