
{ lib, ... }:

{

  options.cryonix-hyprde.palette = lib.mkOption {
    default = {
    # [ General]
      background    = "#161618";  foreground    = "#242628";
    # [ Accent ]
      blackNormal   = "#0e0e0F";  blackBright   = "#52617a";
      redNormal     = "#0053ff";  redBright     = "#3377ff";
      greenNormal   = "#5cc2d6";  greenBright   = "#85d1e0";
      yellowNormal  = "#94c7d1";  yellowBright  = "#B8dae0";
      blueNormal    = "#5c85d6";  blueBright    = "#85a3e0";
      magentaNormal = "#2952a3";  magentaBright = "#3366cc";
      cyanNormal    = "#5Ca4d6";  cyanBright    = "#85bae0";
      whiteNormal   = "#D6e0f5";  whiteBright   = "#edf1f7";
    };
    description = "Cryonix Color Palette";
    type        = lib.types.attrsOf lib.types.str;
  };
}
