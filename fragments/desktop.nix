
{ config, lib, pkgs, ... }:
let

  assetsWlogout = ./assets/wlogout;

  cfg = config.cryonix-hyprde;
  colors = cfg.palette;


# --\[ Shell Scripts ]/--
  shellMenu = pkgs.writeScript "menu.sh" ''
  #!/bin/sh

  alacritty -e env GLYPH_COMMAND=' ' GLYPH_DESKTOP='󰫃 ' TERMINAL_COMMAND='alacritty -e' sway-launcher-desktop
  '';
  shellMpris = pkgs.writeScript "mpris.sh" ''
  #!/bin/sh

  if pgrep -x mpd-mpris > /dev/null; then
    pkill mpd-mpris
  else
    mpd-mpris &
  fi
  '';
  shellWvkbd = pkgs.writeScript "wvkbd.sh" ''
  #!/bin/sh

  if pgrep -x wvkbd-mobintl > /dev/null; then
    pkill wvkbd-mobintl
  else
    wvkbd-mobintl -L 200 --fn 'Terminess Nerd Font Propo 16' &
  fi
  '';


# --\[ Sway Notification Center Config ]/--
  swayncConfig = pkgs.writeText "config.json" ''
  {
    "$schema": "/etc/xdg/swaync/configSchema.json",

    "control-center-margin-top":    22,
    "control-center-margin-bottom": 22,
    "control-center-margin-left":   20,
    "control-center-margin-right":  22,
    "control-center-width":      330,
    "notification-window-width": 400,
    "notification-icon-size": 40,
    "notification-inline-replies": true,
    "positionY": "bottom",
    "transition-time": 200,

    "widgets": [
      "label",
      "notifications",
      "mpris",
      "title",
      "backlight",
      "buttons-grid"
    ],

    "widget-config": {
      "label": {
        "max-lines": 1,
	"text": "         󰍴󰍴< Notifications >󰍴󰍴 "},

      "mpris": {"image-size": 80,  "image-radius": 0 },

      "title": {
        "button-text": " [Clear] ",
	"clear-all-button": true,
        "text": " Control Center  "},

      "backlight": {
        "device": "intel_backlight",
	"label":  " < Light >",
	"min": 1},

      "buttons-grid": {"actions":[
        {
	  "label":          "[󰤯]",
	  "type":           "toggle",
	  "command":        "sh -c '[[ $SWAYNC_TOGGLE_STATE == true ]] && nmcli radio wifi on || nmcli radio wifi off'",
	  "update-command": "sh -c '[[ $(nmcli radio wifi) == \"enabled\" ]] && echo true || echo false'"
	},
	{
	  "label":          "[󰂯]",
	  "type":           "toggle",
	  "command":        "sh -c '[[ $SWAYNC_TOGGLE_STATE == true ]] && bluetoothctl power on || bluetoothctl power off'",
	  "update-command": "bluetoothctl show | grep -q 'Powered: yes' && echo true || echo false"
	},
	{
	  "label":          "[]",
	  "type":           "toggle",
	  "command":        "sh -c '[[ $SWAYNC_TOGGLE_STATE == true ]] && nmcli radio wwan on || nmcli radio wwan off'",
	  "update-command": "sh -c '[[ $(nmcli radio wwan) == \"enabled\" ]] && echo true || echo false'"
	},
	{
	  "label":          "[󰀝]",
	  "active":         false,
	  "type":           "toggle",
	  "command":        "sh -c 'if [[ $SWAYNC_TOGGLE_STATE == true ]]; then rfkill unblock all; else rfkill block all; fi'",
	  "update-command": "rfkill list | grep 'Soft blocked: yes' && echo false || echo true"
	},
	{
	  "label":          "[󱄙]",
	  "type":           "toggle",
	  "command":        "sh -c 'if [[ $SWAYNC_TOGGLE_STATE == true ]]; then nmcli c up hotspot; else nmcli c down hotspot; fi'",
	  "update-command": "nmcli | grep 'wlp2s0: connected to hotspot' && echo true || nmcli | grep 'wlan0: connected to hotspot' && echo true || nmcli | grep 'wlp2s0: disconnected' && echo false || nmcli | grep 'wlan0: disconnected' && echo false"
	},
        {"label": "[󰂳]",  "command": "hyprctl dispatch exec 'alacritty -e bluetuith'"},
        {"label": "[]",  "command": "${shellMpris}"},
        {"label": "[󰅌]",  "command": "hyprctl dispatch exec 'alacritty --class clipse -e clipse'"}
      ]}
    }
  }
  '';
  swayncStyle = pkgs.writeText "style.css" ''
    @define-color canvas_bg     ${colors.background};
    @define-color canvas_semi   rgba(16, 16,  18,  0.6);
    @define-color crystal_glow  rgba(92, 133, 214, 0.6);
    @define-color crystal_text  ${colors.whiteNormal};
    @define-color crystal_dim   ${colors.blackBright};
    @define-color module_accent ${colors.blueNormal};
    @define-color module_light  ${colors.blueBright};
    @define-color module_bg     ${colors.background};
    @define-color module_fg     ${colors.foreground};

    * {font-family: "Terminess Nerd Font Propo";  font-size: 16px;}
    * {border-radius: 0px;}

 /* --\[Notification]/-- */
    .notification-row       {outline: none;}
    .notification-row:focus,
    .notification-row:hover {background: @crystal_glow;}

    .notification {background: @module_fg;  border: none;}

    .notification-action,
    .notification-default-action {
        background: @module_bg;  color:   @crystal_text;
        border:     none;        padding: 4px;}

    .notification-action:hover,
    .notification-default-action:hover {
        background: @crystal_glow;}

    .notification-action             {border-top:   none;  border-right: none;}
    .notification-action:last-child  {border-right: none;}
    .notification-action:first-child {border-bottom-left-radius:  0px;}
    .notification-action:last-child  {border-bottom-right-radius: 0px;}

    .notification-default-action:not(:only-child) {
        border-bottom-left-radius:  0;
        border-bottom-right-radius: 0;}

 /* [Close button] */
    .close-button       {background: transparent;  color: @module_accent;  border: none;}
    .close-button:hover {background: @crystal_glow;}

 /* [Text] */
    .text-box.body, .text-box.summary, .text-box.time {color: @crystal_text;}

 /* [Inline reply] */
    .inline-reply-entry {
        background: @module_bg;  color: @crystal_text;
        border: 2px solid @module_accent;}
    .inline-reply-button {
        background: @module_accent;  color: @crystal_text;  border: none;}
     
    .inline-reply-button:hover {background: @crystal_glow;}
    .inline-reply-button:disabled {
        background: none;  color: ${colors.blackBright};  border-color: transparent;}

 /* --\[Notification Group]/-- */
    .notification-group.collapsed       .notification {background: @module_fg;}
    .notification-group.collapsed:hover .notification {background: @crystal_glow;}
    .notification-group.collapsed       .notification-action,
    .notification-group.collapsed       .notification-default-action {opacity: 80;}

 /* [Floating Notification] */
    .floating-notifications               {background: @module_fg;}
    .floating-notifications .notification {box-shadow: none;}


 /* --\[Control Center]/-- */
    .control-center {
        background: @canvas_bg;  color: @crystal_text;
        border: none;            border-left: 2px solid ${colors.blackNormal};}
    .control-center-list          {background: transparent;}
    .control-center .notification {box-shadow: none;}

 /* [Background window] */
    .blank-window {background: transparent;}


 /* --\[Widget]/-- */
    .widget-title,  .widget-dnd,       .widget-label,
    .widget-volume, .widget-backlight, .widget-inhibitors {
        margin: 0px;  padding: 0px;}

 /* [Title] */
    .widget-title {background: @module_fg;}

 /* [Label] */
    .widget-label {color: @module_light;}

 /* [Button] */
    .widget-title > button, .widget-inhibitors > button {
        background: ${colors.cyanBright};
	color:      ${colors.blackNormal};
	font-size: 24px;  font-weight: bold;
        border:    none;  margin:      0px;  padding: 0px;}
    .widget-title > button:hover, .widget-inhibitors > button:hover {
        background: @module_light;}

 /* [DND switch] */
    .widget-dnd > switch         {background: @module_bg;  border: none;}
    .widget-dnd > switch:checked {background: @module_accent;}
    .widget-dnd > switch slider  {background: @crystal_glow;}

 /* [Slider] */
    .widget-backlight, .widget-volume {background: transparent;}
    scale trough    {background: ${colors.blackNormal};  min-height: 2px;}
    scale highlight {background: @module_accent;   min-height: 2px;}
    scale slider    {background: transparent;      min-height: 2px;  min-width: 2px;}

 /* [Buttons grid] */
    .widget-buttons-grid {
        background: transparent;  margin: 0px;  padding: 18px 6px;}
    .widget-buttons-grid button {
        background: transparent;  color:       @module_accent;
        border:     none;         font-weight: bold;}
    .widget-buttons-grid button.toggle:checked {
        background: @module_accent;  color:       @crystal_text;
	border:     none;            font-weight: bold;}

 /* --\[MPRIS]/-- */
    .widget-mpris-player {
        background: rgba(0, 0, 0, 0.4);
        box-shadow: 0px 0px 4px rgba(0, 0, 0, 0.4);
	margin:     0px;  padding: 0px;}
    .widget-mpris-player button:hover         {background:       @module_light;}
    .widget-mpris-player > box > button:hover {background-color: @crystal_glow;}
    .widget-mpris-title {font-weight: bold;}
  '';


# --\[ Waybar Config ]/--
  waybarConfig = pkgs.writeText "config" ''
  [
 // Top Waybar
    {
      "name":     "top-bar",
      "position": "top",
      "height":    30,

      "modules-left": [
        "custom/canvas-top-left",
	"custom/fragment-top-left",  "network",
	"custom/fragment-top-right"
      ],
      "modules-center": [
	"custom/module-top-right",  "hyprland/window",
	"custom/module-top-left"
      ],
      "modules-right": [
        "custom/fragment-top-left",  "clock",
	"custom/fragment-top-right",
        "custom/canvas-top-right"
      ],

      "custom/canvas-top-left":    {"format": "",  "tooltip": false },
      "custom/canvas-top-right":   {"format": "",  "tooltip": false },
      "custom/module-top-left":    {"format": "",  "tooltip": false },
      "custom/module-top-right":   {"format": "",  "tooltip": false },

      "custom/fragment-top-left":  {"format": "",  "tooltip": false },
      "custom/fragment-top-right": {"format": "",  "tooltip": false },

      "network": {
        "format":              " {ifname} ",
	"format-alt":          " [{bandwidthUpBytes} 󰁡 / {bandwidthDownBytes} 󰁉] ",
	"format-disconnected": " OFFLINE ",
	"format-wifi":         " Access Inherited from [{essid}] ",
	"interval": 1,
	"tooltip": false},

      "hyprland/window": {
        "format": " {title} ",
	"max-length": 40,
	"tooltip": false },

      "clock": {
        "calendar": {
          "mode": "month",
          "format": {
            "months":   "<span color='${colors.blueBright}' font='Terminess Nerd Font Propo 14'>{}</span>",
            "weekdays": "<span background='${colors.foreground}' color='${colors.cyanNormal}' font='Terminess Nerd Font Propo 14'>{}</span>",
            "weeks":    "<span background='${colors.redBright}' color='${colors.blackNormal}' font='Terminess Nerd Font Propo 14'>W{}</span>",
            "days":     "<span color='${colors.whiteNormal}' font='Terminess Nerd Font Propo 14'>{}</span>",
            "today":    "<span color='${colors.blueBright}' font='Terminess Nerd Font Propo 14'><u>{}</u></span>"},
          "on-scroll": 1,
	  "weeks-pos": "right"},
	"format": " {:%a %d-%b-%Y / %T %Z} ",
	"interval": 1,
	"tooltip-format": "{calendar}"}
   },
 // ends of Top waybar

 // Bottom waybar
    {
      "name":     "bottom-bar",
      "position": "bottom",
      "height":   30,

      "modules-left": [
        "custom/canvas-bottom-left",  "custom/menu",
	"custom/divide-bottom-left",  "hyprland/workspaces",
	"custom/module-bottom-left"
      ],
      "modules-right": [
        "custom/fragment-bottom-left",  "battery#0", "battery#1",
	"custom/fragment-bottom-right",
	"custom/module-bottom-right",   "keyboard-state",
	"custom/divide-bottom-right",   "custom/osk",
	"custom/divide-bottom-right",   "wireplumber",
	"custom/divide-bottom-right",   "custom/notification",
        "custom/canvas-bottom-right"
      ],

      "custom/canvas-bottom-left":    {"format": "",  "tooltip": false },
      "custom/canvas-bottom-right":   {"format": "",  "tooltip": false },
      "custom/divide-bottom-left":    {"format": "",  "tooltip": false },
      "custom/divide-bottom-right":   {"format": "",  "tooltip": false },
      "custom/module-bottom-left":    {"format": "",  "tooltip": false },
      "custom/module-bottom-right":   {"format": "",  "tooltip": false },

      "custom/fragment-bottom-left":  {"format": "",  "tooltip": false },
      "custom/fragment-bottom-right": {"format": "",  "tooltip": false },

      "custom/menu": {
        "format": " ",
	"on-click": "hyprctl dispatch exec ${shellMenu}",
	"tooltip-format": "Menu"},

      "hyprland/workspaces": {
        "format": "{icon}",
	"format-icons": {"active": ""},
	"persistent-workspaces": {"*": 9}},

      "battery#0": {
        "bat": "BAT0",
	"bat-compatibility": true,
	"format": " Bat.0 [{capacity}%] ",
	"interval": 1,
	"states": {
	  "warning":  20,
	  "critical": 5
	},
      },
      "battery#1": {
        "bat": "BAT1",
	"bat-compatibility": true,
	"format": "/ 1 [{capacity}%] ",
	"interval": 1,
	"states": {
	  "warning":  20,
	  "critical": 5
	},
      },

      "keyboard-state": {
        "capslock": true,
	"format": " Caps [{icon}] ",
	"format-icons": {
	  "locked":   "<span color='${colors.redBright}' >A</span>",
	  "unlocked": "<span color='${colors.blueBright}'>a</span>"}},

      "custom/osk": {
        "format": " 󰌓 ",
	"on-click": "exec ${shellWvkbd}",
	"tooltip-format": "On-Screen Keyboard"},

      "wireplumber": {
        "format": " Vol. [<span color='${colors.blueBright}'>{volume}%</span>] ",
	"format-muted": " V.[<span color='${colors.blueBright}'>Silent</span>] ",
	"on-click": "hyprctl dispatch exec 'alacritty -e alsamixer'",
	"tooltip": false },

      "custom/notification": {
        "escape":  true,
        "exec":    "swaync-client -swb",
	"exec-if": "which swaync-client",
        "format":  " <span size='20pt'>{icon}</span>",
	"format-icons": {
	  "notification":               "󰼩",  "none":               "󰜗",
	  "dnd-notification":           "󰼩",  "dnd-none":           "󰜗",
	  "inhibited-notification":     "󰼩",  "inhibited-none":     "󱓣",
	  "dnd-inhibited-notification": "󰼩",  "dnd-inhibited-none": "󱓣"},
	"on-click": "swaync-client -t -sw",
	"return-type": "json",
	"tooltip": false}
    }
 // ends of bottom waybar
  ]
  '';
  waybarStyle = pkgs.writeText "style.css" ''
    @define-color top_module       rgba(0, 0, 0, 0.6);
    @define-color top_fragments    ${colors.blueNormal};
    @define-color bottom_module    ${colors.background};
    @define-color bottom_fragments ${colors.whiteNormal};
    @define-color crystal_text     ${colors.whiteNormal};

    * {font-family: "Terminess Nerd Font Propo";}

    window#waybar {
        background-color: transparent;
        border-bottom:    none;}
  
    #custom-canvas-top-left,    #custom-canvas-top-right,
    #custom-canvas-bottom-left, #custom-canvas-bottom-right,
    #custom-module-top-left,    #custom-module-top-right,
    #custom-module-bottom-left, #custom-module-bottom-right {
        font-size: 30px;}

    #custom-fragment-top-left,    #custom-fragment-top-right,
    #custom-fragment-bottom-left, #custom-fragment-bottom-right {
        font-size: 18px;}

    #custom-osk {
        font-size: 20px;}

    #battery, #clock, #keyboard-state, #network, #window, #wireplumber {
        font-size: 16px;}

 /* [Corner color] */
    #custom-canvas-top-left,    #custom-canvas-top-right,
    #custom-canvas-bottom-left, #custom-canvas-bottom-right {
        color: black;}

 /* [Font color] */
    #custom-osk,
    #clock, #keyboard-state, #network, #wireplumber {
        color: @crystal_text;
	text-shadow: 0px 0px 2px ${colors.magentaBright};}

 /* [Top Bar background color] */
    #custom-module-top-left,    #custom-module-top-right {
        color: @top_module;}

 /* [Top Bar Fragment background] */
    #custom-fragment-top-left,  #custom-fragment-top-right {
        color: @top_fragments;}
    #network, #clock {
        background-image: linear-gradient(
	    to top,
	    transparent    20%,
	    @top_fragments 20%,
	    @top_fragments 80%,
	    transparent    80%);}


 /* [Bottom Bar background color] */
    #custom-canvas-bottom-left, #custom-canvas-bottom-right,
    #custom-divide-bottom-left, #custom-divide-bottom-right,
    #custom-menu,               #custom-notification,
    #custom-osk,                #keyboard-state,
    #workspaces,                #wireplumber {
        background: @bottom_module;}

    #custom-module-bottom-left, #custom-module-bottom-right {
        color: @bottom_module;}

 /* [Bottom Bar Module divider color] */
    #custom-divide-bottom-left, #custom-divide-bottom-right {
        color: ${colors.blackBright};  font-size: 18px;}

 /* [Bottom Bar Fragment background] */
    #custom-fragment-bottom-left, #custom-fragment-bottom-right {
        color: @bottom_fragments;}
    #battery {
        background-image: linear-gradient(
	    to top,
	    transparent       20%,
	    @bottom_fragments 20%,
	    @bottom_fragments 80%,
	    transparent       80%);}

    #custom-menu {color: ${colors.blueNormal};  font-size: 24px;}

 /* [Battery Module] */
    #battery          {color: ${colors.magentaNormal};}
    #battery-warning  {color: ${colors.redNormal};}
    #battery-critical {color: ${colors.blackNormal};}

 /* [Hyprland Module] */
    #window {
        background: @top_module;
	color: @crystal_text;
	text-shadow: 0px 0px 2px ${colors.blueNormal},
	             0px 0px 2px black;}

    #workspaces button {font-size: 18px;}
    #workspaces button {
        margin:  0px;
        padding: 0px 5px;}
    #workspaces button.empty   {color: ${colors.blackBright};}
    #workspaces button.visible {color: ${colors.blueNormal};}
    #workspaces button.default {color: ${colors.blueNormal};}
    #workspaces button.active  {color: ${colors.redBright};}

 /* [Notification Module] */
    #custom-notification {color: ${colors.cyanBright};}
  '';

# --\[ Wlogout Config ]/--
  wlogoutConfig = pkgs.writeText "layout" ''
  {
    "label"   : "lock",
    "action"  : "loginctl lock-session",
    "text"    : "  Lock  ",  "keybind" : "l"}
  {
    "label"   : "hibernate",
    "action"  : "systemctl hibernate",
    "text"    : " Hibernate ",  "keybind" : "h"}
  {
    "label"   : "logout",
    "action"  : "loginctl terminate-user $USER",
    "text"    : " Logout ",  "keybind" : "q"}
  {
    "label"   : "shutdown",
    "action"  : "systemctl poweroff",
    "text"    : " Shutdown ",  "keybind" : "p"}
  {
    "label"   : "suspend",
    "action"  : "systemctl suspend",
    "text"    : " Sleeps ",  "keybind" : "s"}
  {
    "label"   : "reboot",
    "action"  : "systemctl reboot",
    "text"    : " Reboot ",  "keybind" : "r"}
  '';
  wlogoutStyle = pkgs.writeText "style.css" ''
    * {
      background-image: none;  box-shadow: none;
      font-family: "Terminess Nerd Font Propo", monospaces;}

    window {background-color: rgba(8, 8, 10, 0.2);}

    button {
      background-color: transparent;  background-position: center;
      background-repeat: no-repeat;   background-size: 60%;
      border: none;  border-radius: 0;
      color: ${colors.whiteNormal};  margin: 8px;
      text-decoration-color: ${colors.blueNormal};  text-shadow: 0 0 10px ${colors.blueNormal};}
    button:focus  {background-color: rgba(40, 81,  162, 0.6);  outline-style: none;}
    button:active {background-color: rgba(50, 101, 204, 0.6);  outline-style: none;}
    button:hover  {background-color: rgba(30, 60,  122, 0.6);  outline-style: none;}

    #lock      {background-image: image(url("/etc/wlogout/assets/lock.png"));}
    #logout    {background-image: image(url("/etc/wlogout/assets/logout.png"));}
    #suspend   {background-image: image(url("/etc/wlogout/assets/sleep.png"));}
    #hibernate {background-image: image(url("/etc/wlogout/assets/hibernate.png"));}
    #shutdown  {background-image: image(url("/etc/wlogout/assets/shutdown.png"));}
    #reboot    {background-image: image(url("/etc/wlogout/assets/reboot.png"));}
  '';


in {

  imports = [ ../theme.nix ];


  config = lib.mkIf cfg.desktop.enable {
    boot = {
      kernelParams = [ "quiet" "splash" ];

      plymouth = {
        enable = true;
        font   = "${pkgs.terminus_font_ttf}/share/fonts/truetype/TerminusTTF.ttf";
	logo   = "${pkgs.nixos-icons}/share/icons/hicolor/64x64/apps/nix-snowflake.png";
      };
    };

    
    environment = {
      etc = {
      # [ Sway Notiication Center ]
        "xdg/swaync/config.json".source = swayncConfig;
	"xdg/swaync/style.css".source   = swayncStyle;
      # [ Waybar ]
        "xdg/waybar/config".source    = waybarConfig;
	"xdg/waybar/style.css".source = waybarStyle;
      # [ WLogout ]
        "wlogout/assets/lock.png".source      = "${assetsWlogout}/lock.png";
        "wlogout/assets/logout.png".source    = "${assetsWlogout}/logout.png";
        "wlogout/assets/sleep.png".source     = "${assetsWlogout}/sleep.png";
        "wlogout/assets/hibernate.png".source = "${assetsWlogout}/hibernate.png";
        "wlogout/assets/shutdown.png".source  = "${assetsWlogout}/shutdown.png";
        "wlogout/assets/reboot.png".source    = "${assetsWlogout}/reboot.png";
        "wlogout/layout".source    = wlogoutConfig;
	"wlogout/style.css".source = wlogoutStyle; 
      };
      sessionVariables = {
        GTK_THEME  = "Materia-dark";
	ICON_THEME = "Fluent-dark";
      };
      systemPackages = with pkgs; [
      # [ Theme ]
        fluent-icon-theme
	materia-theme
	terminus_font_ttf
      # [ Tools ]
        bluetuith
	clipse
        hypridle
	mpd-mpris
        sway-launcher-desktop
        swaynotificationcenter
	waybar
	wlogout
	wvkbd
      ];
    };
  };
}
