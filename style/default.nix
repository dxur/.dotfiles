{inputs, pkgs, ...}:

{
  imports = [
    inputs.stylix.homeModules.stylix
  ];

  programs.helix.settings = {
    theme = "tokyonight";
    # font = {
    #   normal = {
    #     family = "JetBrains Mono NL";
    #     style = "SemiBold";
    #   };
    #   size = 14;
    # };
  };

  home.packages = with pkgs; [
    noto-fonts-cjk-sans
  ];

  fonts.fontconfig = {
    enable = true;
    defaultFonts = {
      serif = [
        "Noto Serif"
      ];

      sansSerif = [
        "Noto Sans"
        "Noto Sans Arabic"
      ];

      monospace = [
        "JetBrainsMonoNL NFM SemiBold"
      ];

      emoji = [
        "Noto Color Emoji"
      ];
    };
  };

  stylix = {
    enable = true;
    polarity = "dark";
    base16Scheme = "${pkgs.base16-schemes}/share/themes/tokyo-night-dark.yaml";

    targets = {
      helix.enable = false;
      fontconfig.enable = false;
    };

    cursor = {
      package = pkgs.vanilla-dmz;
      name = "DMZ-Black";
      size = 14;
    };

    icons = {
      enable = true;
      package = pkgs.papirus-icon-theme;
      dark = "Papirus-Dark";
      light = "Papirus-Light";
    };

    fonts = {
      sizes = {
        applications = 12;
        terminal = 14;
      };

      serif = {
        package = pkgs.noto-fonts;
        name = "Noto Serif";
      };

      sansSerif = {
        package = pkgs.noto-fonts;
        name = "Noto Sans";
      };

      monospace = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrainsMonoNL NFM SemiBold";
      };

      emoji = {
        package = pkgs.noto-fonts-color-emoji;
        name = "Noto Color Emoji";
      };
    };
  };
}
