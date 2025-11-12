{ config, lib, pkgs, ...}:

{
  programs.waybar = {
    enable = true;
    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        height = 18;
        spacing = 0;
        output = [
          "eDP-1"
          "HDMI-A-1"
        ];
        modules-left = [
          "niri/workspaces"
        ];
        modules-center = [
          "clock"
        ];
        modules-right = [
          "pulseaudio"
          "cpu"
          "memory"
          "network"
          "bluetooth"
          "backlight"
          "battery"
          "tray"
        ];
        "keyboard-state" = {
          numlock = true;
          capslock = true;
          format = "{name} {icon}";
          format-icons = {
            locked = "[L]";
            unlocked = "[U]";
          };
        };
        "niri/workspaces" = {
          on-click = "activate";
          sort-by-number = true;
          all-outputs = true;
          disable-scroll = true;
          persistent-workspaces = {
            "1" = [];
            "2" = [];
            "3" = [];
            "4" = [];
            "5" = [];
          };
          format = "{value}";
        };
        "niri/window" = {
          max-length = 30;
        };
        "bluetooth" = {
          format = "{status} [BT]";
          format-disabled = "";
          format-connected = "{num_connections} pair [BT]";
          tooltip-format = "{controller_alias}\t{controller_address}";
          tooltip-format-connected = "{controller_alias}\t{controller_address}\n\n{device_enumerate}";
          tooltip-format-enumerate-connected = "{device_alias}\t{device_address}";
        };
        "mpd" = {
          format = "{stateIcon} ({elapsedTime:%M:%S}/{totalTime:%M:%S})";
          format-disconnected = "off [MPD]";
          format-stopped = "{randomIcon} pause [MPD]";
          unknown-tag = "n/a";
          interval = 2;
          consume-icons = {
            "on" = "[C]";
          };
          random-icons = {
            off = "[X]";
            on = "[O]";
          };
          repeat-icons = {
            on = "[R]";
          };
          single-icons = {
            on = "[S]";
          };
          state-icons = {
            paused = "[||]";
            playing = "[>]";
          };
          tooltip-format = "mpd (connected)";
          tooltip-format-disconnected = "mpd (disconnected)";
        };
        "tray" = {
          icon-size = 13;
          spacing = 8;
        };
        "clock" = {
          interval = 60;
          tooltip = false;
          format = "{:%R | %a, %d/%m/%y}";
        };
        "cpu" = {
          format = "{usage}% [CPU]";
          tooltip = false;
        };
        "memory" = {
          format = "{}% [MEM]";
        };
        "temperature" = {
          critical-threshold = 80;
          format-critical = "{temperatureC}°C [T]";
          format = "{temperatureC}°C [T]";
          format-icons = [
            "[L1]"
            "[L2]"
            "[L3]"
            "[L4]"
          ];
        };
        "backlight" = {
          format = "{percent}% [B]";
          format-icons = [
            "[0]" "[1]" "[2]" "[3]" "[4]" "[5]" "[6]" "[7]" "[8]" "[9]" "[10]"
          ];
        };
        "battery" = {
          states = {
            critical = 10;
            warning = 20;
            good = 90;
            full = 100;
            over = 101;
          };
          interval = 2;
          format = "{capacity}% [BAT]";
          format-charging = "{capacity}% [BAT] [+]";
          format-plugged = "{capacity}% [BAT] [P]";
          format-alt = "{time} [BAT]";
          format-icons = [
            "[0]" "[1]" "[2]" "[3]" "[4]"
          ];
        };
        "network" = {
          format-wifi = "{bandwidthDownBytes} D {bandwidthUpBytes} U {signalStrength}% [WIFI]";
          format-ethernet = "{bandwidthDownBytes} D {bandwidthUpBytes} U {ipaddr}/{cidr} [ETH]";
          tooltip-format = "{ifname} via {gwaddr} ->";
          format-linked = "{ifname} (no ip) ->";
          format-disconnected = "off ->";
          format-alt = "{ifname} = {ipaddr}/{cidr} ->";
          interval = 2;
        };
        "pulseaudio" = {
          format = "{volume}% [PA] {format_source}";
          format-bluetooth = "{volume}% [PA-BT] {format_source}";
          format-bluetooth-muted = "[PA-X] {format_source}";
          format-muted = "{volume}% [PA-X] {format_source}";
          format-source = "{volume}% [S]";
          format-source-muted = "{volume}% [X]";
          format-icons = {
            headphone = "[H]";
            hands-free = "[HF]";
            headset = "[HS]";
            phone = "[P]";
            portable = "[P]";
            car = "[C]";
            default = [
              "[D1]" "[D2]" "[D3]"
            ];
          };
        };
      };
    };
    style = ''
      /* General settings */
      * {
        font-family: "Fira Code", "monospace";
        font-size: 12px;
      }

      window#waybar {
        color: #ebdbb2; /* fg */
        background-color: #282828; /* bg */
        border-bottom: 0px solid #458588; /* bright blue */
        transition-property: background-color;
        transition-duration: 0.5s;
      }

      window#waybar.hidden {
        opacity: 0.2;
      }

      window#waybar.termite {
        background-color: #458588; /* bright blue */
      }

      window#waybar.chromium {
        background-color: #458588; /* bright blue */
        border: none;
      }

      button {
        box-shadow: inset 0 0px transparent;
        border: none;
        border-radius: 0;
      }

      button:hover {
        background: inherit;
        box-shadow: inset 0 0px #ebdbb2; /* fg */
      }

      #workspaces button {
        padding: 0 8px;
        background-color: transparent;
      }

      #workspaces button:hover {
        background: rgba(0, 0, 0, 0.2);
      }

      #workspaces button.focused {
        background-color: #458588; /* bright blue */
        box-shadow: inset 0 0px #ebdbb2; /* fg */
      }

      #workspaces button.urgent {
        background-color: #fb4934; /* bright red */
      }

      #backlight,
      #battery,
      #bluetooth,
      #clock,
      #cpu,
      #disk,
      #memory,
      #mode,
      #mpd,
      #network,
      #pulseaudio,
      #temperature,
      #tray,
      #wireplumber {
        padding: 0 8px;
      }

      #window,
      #workspaces {
        margin: 0 8px;
      }

      .modules-left > widget:first-child > #workspaces {
        margin-left: 0;
      }

      .modules-right > widget:last-child > #workspaces {
        margin-right: 0;
      }

      #backlight {
        color: #ebdbb2;
        background-color: transparent;
        border-bottom: 0px solid #b16286; /* bright purple */
      }

      @keyframes blink {
        to {
          color: #ebdbb2;
          background-color: transparent;
          border-bottom: 0px solid #b8bb26; /* bright green */
        }
      }

      #battery {
        color: #ebdbb2;
        background-color: transparent;
        border-bottom: 0px solid #b8bb26; /* bright green */
      }

      #battery.critical.discharging {
        animation: blink 1s infinite;
        background-color: #fb4934; /* bright red */
      }

      #battery.warning.discharging {
        animation: blink 1s infinite;
        background-color: #fabd2f; /* bright yellow */
      }

      #battery.good {
        animation: none;
        background-color: transparent;
      }

      #battery.full.charging {
        animation: blink 1s infinite;
        background-color: #fabd2f; /* bright yellow */
      }

      #battery.over.charging {
        animation: blink 1s infinite;
        background-color: #fb4934; /* bright red */
      }

      #bluetooth {
        color: #ebdbb2;
        background-color: transparent;
        border-bottom: 0px solid #fabd2f; /* bright yellow */
      }

      #clock {
        color: #ebdbb2;
        background-color: transparent;
        border-bottom: 0px solid #b8bb26; /* bright green */
      }

      label:focus {
        color: #ebdbb2;
        background-color: transparent;
        border-bottom: 0px solid #458588; /* bright blue */
      }

      #cpu {
        color: #ebdbb2;
        background-color: transparent;
        border-bottom: 0px solid #b16286; /* bright purple */
      }

      #disk {
        color: #ebdbb2;
        background-color: transparent;
        border-bottom: 0px solid #b8bb26; /* bright green */
      }

      #memory {
        color: #ebdbb2;
        background-color: transparent;
        border-bottom: 0px solid #fabd2f; /* bright yellow */
      }

      #mode {
        color: #ebdbb2;
        background-color: #458588; /* bright blue */
        border-bottom: 0px solid #ebdbb2; /* fg */
      }

      #mpd {
        background-color: transparent;
      }

      #mpd.disconnected,
      #mpd.stopped,
      #mpd.paused {
        background-color: transparent;
      }

      #network {
        color: #ebdbb2;
        background-color: transparent;
        border-bottom: 0px solid #b8bb26; /* bright green */
      }

      #network.disconnected {
        color: #ebdbb2;
        background-color: transparent;
        border-bottom: 0px solid #b8bb26; /* bright green */
      }

      #pulseaudio,
      #pulseaudio.muted {
        color: #ebdbb2;
        background-color: transparent;
        border-bottom: 0px solid #b8bb26; /* bright green */
      }

      #temperature {
        color: #ebdbb2;
        background-color: transparent;
        border-bottom: 0px solid #b8bb26; /* bright green */
      }

      #temperature.critical {
        background-color: transparent;
        border-bottom: 0px solid #fb4934; /* bright red */
      }

      #tray {
        background-color: transparent;
        border-bottom: 0px solid #458588; /* bright blue */
      }

      #tray > .passive {
        -gtk-icon-effect: dim;
      }

      #tray > .needs-attention {
        -gtk-icon-effect: highlight;
        background-color: transparent;
        border-bottom: 0px solid #458588; /* bright blue */
      }

      #wireplumber,
      #wireplumber.muted {
        color: #ebdbb2;
        background-color: transparent;
        border-bottom: 0px solid #fabd2f; /* bright yellow */
      }
    '';
  };
}

