{ pkgs, inputs, ... }:

{
  imports = [
    ./packages.nix
    ./services.nix
    ../style
    ../input
    ../terminal
    ../wm
  ];
  
  home.username = "dxur";
  home.homeDirectory = "/home/dxur";
  home.stateVersion = "25.05";

  programs.home-manager.enable = true;
}
