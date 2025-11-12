{config, pkgs, ...}:

{
  programs.alacritty = {
    enable = true;
    theme = "gruvbox_dark";
    settings = {
      window.padding = {
        x = 4;
        y = 4;
      };
    };
  };

  programs.fish = {
    enable = true;
    shellAliases = {
      hm = "home-manager";
    };
  };

  programs.helix = {
    enable = true;
    settings = {
      editor.mouse = false;
      # editor.clipboard = "system";
      editor.rulers = [ 100 ];
      editor.cursor-shape = {
        normal = "block";
        insert = "bar";
        select = "underline";
      };
    };
  };

  home.sessionVariables = {
    EDITOR = "hx";
  };
}
