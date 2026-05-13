
{ config, lib, pkgs, ... }:
let

  cfg = config.cryonix-hyprde;
  colors = cfg.palette;


# --\[ Wofi Config ]/--
  wofiStyle = pkgs.writeText "style.css" ''
    @define-color canvas_bg     ${colors.background};
    @define-color canvas_fg     ${colors.foreground};
    @define-color canvas_edge   ${colors.cyanBright};
    @define-color canvas_frame  ${colors.blackBright};

    @define-color crystal_text  ${colors.whiteNormal};
    @define-color crystal_dark  ${colors.redNormal};

    @define-color inter_frame   ${colors.blueNormal};

    @define-color crystal_bg    ${colors.blueNormal};
    @define-color crystal_glow  ${colors.greenBright};
    @define-color crystal_light ${colors.yellowNormal};


    window {
      background-color: @canvas_fg;
      border: 1px solid @canvas_edge;}

    #input {
      background-color: transparent;
      border: 1px solid @crystal_text;
      color: @crystal_text;
      font-size: 14px;  font-family: "Terminess Nerd Font Propo", monospaces;
      margin: 8px;}

    #entry {background-color: @canvas_bg;}
    #entry:selected {
      background-image: linear-gradient(
        to top right, @crystal_bg,
                      @crystal_glow);
      background-color: transparent;}

    #inner-box {background-color: @canvas_bg;  border: none;  margin: 8px;}
    #outer-box {background-color: @canvas_fg;  margin: 4px;}

    #scroll {background-color: @canvas_bg;  color: @inter_frame;}

    #text {
      color: @crystal_text;  font-size: 12px;
      font-family: "Terminess Nerd Font Propo", monospaces;}
    #text:selected { color: @crystal_dark; }
  '';


in {

  imports = [ ../theme.nix ];


  config = lib.mkIf cfg.wofi.enable {
    environment = {
      etc."xdg/wofi/style.css".source = wofiStyle; 
      systemPackages = [ pkgs.wofi ];
    };
  };
}
