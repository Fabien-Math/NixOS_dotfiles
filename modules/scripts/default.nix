{
  pkgs,
  lib,
  host,
  config,
  ...
}:
let
  inherit (import ../../hosts/${host}/variables.nix) terminal;
in
let
  # Define your custom args once
  scriptArgs = {
    inherit
      host
      pkgs
      lib
      config
      terminal
      ;
  };

  scripts = [
    (import ./rebuild.nix scriptArgs)
    (import ./rollback.nix scriptArgs)
    (import ./launcher.nix scriptArgs)
    (import ./network.nix scriptArgs)
    (import ./tmux-sessionizer.nix scriptArgs)
    (import ./extract.nix scriptArgs)
    (import ./driverinfo.nix scriptArgs)
    # Add new scripts here as you create them
    (import ./rebuild-offline.nix scriptArgs)
    (import ./ros2-base-attacher.nix scriptArgs)
    (import ./ros2-jazzy-attacher.nix scriptArgs)
  ];
in
{
  environment.systemPackages = scripts;
}
