{config, pkgs, ...}:

{
  home.packages = with pkgs; [
    xremap
  ];

  home.file.".config/xremap/config.yml".text = builtins.readFile ./config.yml;

  systemd.user.services.xremap = {
    Unit = {
      Description = "Xremap daemon";
      After = [ "graphical.target" ];
    };
    Service = {
      ExecStart = ''${pkgs.xremap}/bin/xremap .config/xremap/config.yml'';
      Restart = "on-failure";
      RestartSec = 3;
      TimeoutStopSec = 90;
    };
    Install = {
      WantedBy = [ "default.target" ];
    };
  };
}
