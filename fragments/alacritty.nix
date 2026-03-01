
{ config, lib, pkgs, ... }:
let

  cfg = config.cryonix;
  colors = cfg.palette;

in {

  imports = [ ../theme.nix ];


  config = lib.mkIf cfg.alacritty.enable {
    environment = {
      etc."xdg/alacritty/alacritty.toml".text = ''
  [colors]
    [colors.primary]
      background = "${colors.background}"
      foreground = "#FFFFFF"
    [colors.normal]
      black   = "${colors.blackNormal}"
      red     = "${colors.redNormal}"
      green   = "${colors.greenNormal}"
      yellow  = "${colors.yellowNormal}"
      blue    = "${colors.blueNormal}"
      magenta = "${colors.magentaNormal}"
      cyan    = "${colors.cyanNormal}"
      white   = "${colors.whiteNormal}"
    [colors.bright]
      black   = "${colors.blackBright}"
      red     = "${colors.redBright}"
      green   = "${colors.greenBright}"
      yellow  = "${colors.yellowBright}"
      blue    = "${colors.blueBright}"
      magenta = "${colors.magentaBright}"
      cyan    = "${colors.cyanBright}"
      white   = "${colors.whiteBright}"

  [cursor]
    style = {shape = "Underline", blinking = "On"}
    vi_mode_style = {shape = "Beam", blinking = "On"}
    blink_interval = 300
    blink_timeout = 0

  [font]
    normal = {family = "Terminess Nerd Font Propo", style = "Regular"}
    size   = 14
      '';

      systemPackages = [ pkgs.alacritty ];
    };
  };
}
