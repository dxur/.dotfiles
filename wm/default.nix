{config, pkgs, ...}:

{
  imports = [
    ./launcher.nix
    ./shell.nix
  ];

  home.packages = with pkgs; [
    niri
    brightnessctl
    xwayland-satellite
  ];

  wayland.systemd.target = "niri.service";

  # systemd.user.services.graphical = {
  #   Unit = {
  #     Description = "Niri WM graphical session";
  #   };
  #   Service = {
  #     Type = "simple";
  #     Environment = [ "PATH=/run/wrappers/bin:/run/current-system/sw/bin:%h/.nix-profile/bin:/nix/profile/bin" ];
  #     UnsetEnvironment = "DISPLAY WAYLAND_DISPLAY WAYLAND_SOCKET";
  #     ExecStart = [ "${pkgs.niri}/bin/niri"];
  #     Restart = "no";
  #   };
  # };

  # systemd.user.targets.niri-session = {
  #   Unit = {
  #     Description = "Niri WM graphical session target";
  #     Wants = [ "graphical-session.target" ];
  #     BindsTo = [ "graphical.service" ];
  #   };
  # };

  home.file.".config/niri/config.kdl" = {
    source = ./config.kdl;
  };

  home.file.".config/.greetd" = {
    text = "#!/usr/bin/env sh\nniri-session&>/dev/null";
    executable = true;
  };
}
