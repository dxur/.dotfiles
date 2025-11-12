{config, pkgs, ...}:

{
  programs.fuzzel = {
    enable = true;
    settings = {
      main = {
        terminal        = "alacritty -e";
        width           = 25;          # width in characters (you already had this)
        line-height     = 28;          # reduce slightly from 32 for smaller height
        fields          = "name,generic,comment,categories,filename,keywords";
        show-actions    = "yes";
        exit-on-keyboard-focus-loss = "no";
        layer           = "overlay";   # ensure overlay mode so it’s on top
        lines           = 6;           # fewer lines visible => more compact
        minimal-lines   = true;        # shrink list if fewer entries
        # anchor          = "top-left"; # position on screen to minimize footprint
        x-margin        = 10;
        y-margin        = 10;
        icons-enabled   = false;       # disable icons to reduce size
      };
      border = {
        width   = 4;
        radius  = 0;
      };
    };
  };
}
