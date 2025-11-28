{ pkgs, ...}:

{
  nixpkgs.config = {
    allowUnfree = true;
  };

  fonts.fontconfig.enable = true;

  programs.git = {
    enable = true;
    userEmail = "djnxur@gmail.com";
    userName = "dxur";
    extraConfig = {
      init.defaultBranch = "main";
    };
  };

  home.packages = with pkgs; [
    tinymist
    nautilus
    wl-clipboard
    fastfetch
    direnv
    htop
    tree
    file
    cmatrix
    peaclock
    cava
    rustup
    clang
    yazi
    zellij
    swww
    niri
    loupe
    vscode
    google-chrome
    firefox
    nix
  ];

  home.sessionPath = [
    ".cargo/bin"
  ];
}
