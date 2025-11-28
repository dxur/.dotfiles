{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  boot.loader.systemd-boot.enable = false;
  boot.loader.grub.enable = true;
  boot.loader.grub.device = "nodev";
  boot.loader.grub.efiSupport = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.efi.efiSysMountPoint = "/boot";

  boot.plymouth.enable = true;
  boot.plymouth.theme = "spinner";

  boot.kernel.sysctl."vm.overcommit_memory" = "1";

  boot.kernelParams = [
    "zswap.enabled=1"
    "zswap.compressor=zstd"
    "zswap.max_pool_percent=20"
    "zswap.shrinker_enabled=1"
    # "mem_sleep_default=deep"
    "resume_offset=612352"
  ];

  powerManagement.enable = true;

  systemd.sleep.extraConfig = ''
    HibernateDelaySec=30m
    SuspendState=mem
  '';

  services.logind = {
    lidSwitch = "suspend";
    powerKey = "hibernate";
    powerKeyLongPress = "poweroff";
  };

  swapDevices = [{
    device = "/var/lib/swapfile";
    size = 16*1024;
  }];

  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;
  services.udev.extraRules = ''
    KERNEL=="uinput", GROUP="input", TAG+="uaccess"
  '';

  networking.hostName = "xur";
  networking.networkmanager.enable = true;

  time.timeZone = "Africa/Algiers";

  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # services.xserver.enable = true;
  # services.displayManager.sddm.enable = true;
  # services.desktopManager.plasma6.enable = true;
  # services.xserver.libinput.enable = true;
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        user = "dxur";
          # command = "systemctl --user --wait start graphical.service";
          command = "sh -c '.config/.greetd || $SHELL'";
      };
    };
  };

  programs.adb.enable = true;
  programs.dconf.enable = true;
  security.polkit.enable = true;

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  services.printing.enable = true;

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    #jack.enable = true;
  };

  users.defaultUserShell = pkgs.fish;
  users.users.dxur = {
    isNormalUser = true;
    description = "DxUr";
    extraGroups = [ "networkmanager" "wheel" "input" "adbusers" ];
  };

  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      fish_vi_key_bindings
    '';
  };

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    vim
    tmux
    git
  ];

  services.interception-tools = {
    enable = true;

    plugins = with pkgs.interception-tools-plugins; [
      caps2esc
      dual-function-keys
    ];

    udevmonConfig = ''
      - JOB: "${pkgs.interception-tools}/bin/intercept -g $DEVNODE \
              | ${pkgs.interception-tools-plugins.caps2esc}/bin/caps2esc \
              | ${pkgs.interception-tools}/bin/uinput -d $DEVNODE"
        DEVICE:
          EVENTS:
            EV_KEY: [KEY_CAPSLOCK]
    '';
  };

  # environment.etc."dual-function-keys.yaml".text = ''
  #   MAPPINGS:
  #     - KEY: KEY_ENTER
  #       TAP: KEY_ENTER
  #       HOLD: KEY_LEFTCTRL
  #     - KEY: KEY_SPACE
  #       TAP: KEY_SPACE
  #       HOLD: KEY_LEFTMETA
  # '';

  system.stateVersion = "25.05";
}
