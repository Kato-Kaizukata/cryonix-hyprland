
{ config, lib, pkgs, ... }:
let

  cfg = config.cryonix-hyprde;
  colors = cfg.palette;


# --\[ Btop Theme ]/--
  btopTheme = pkgs.writeText "cryonix.theme" ''
  # Theme: Cryonix
  # By: Kato Kaizukata

  # --\[Main]/--
  theme[main_bg] = "${colors.background}"
  theme[main_fg] = "${colors.whiteNormal}"

  # --\[Section Title]/--
  theme[title] = "${colors.blueNormal}"
  theme[hi_fg] = "${colors.redBright}"

  # --\[Section Box Outline]/--
  theme[cpu_box]  = "${colors.whiteNormal}"
  theme[mem_box]  = "${colors.whiteNormal}"
  theme[net_box]  = "${colors.whiteNormal}"
  theme[proc_box] = "${colors.whiteNormal}"


  # --\[Graph Color]/--
  # CPU Graph
  theme[cpu_start] = "${colors.cyanBright}"
  theme[cpu_mid]   = "${colors.blueNormal}"
  theme[cpu_end]   = "${colors.redBright}"
  # CPU Temp
  theme[temp_start] = "${colors.cyanBright}"
  theme[temp_mid]   = "${colors.blueNormal}"
  theme[temp_end]   = "${colors.redBright}"

  # Mem/Disk Meter
  theme[free_start] = "${colors.greenBright}"
  theme[free_mid]   = "${colors.greenNormal}"
  theme[free_end]   = "${colors.cyanNormal}"
  #
  theme[cached_start] = "${colors.cyanBright}"
  theme[cached_mid]   = "${colors.cyanNormal}"
  theme[cached_end]   = "${colors.blueNormal}"
  #
  theme[available_start] = "${colors.cyanBright}"
  theme[available_mid]   = "${colors.blueNormal}"
  theme[available_end]   = "${colors.redBright}"
  #
  theme[used_start] = "${colors.blueNormal}"
  theme[used_mid]   = "${colors.redBright}"
  theme[used_end]   = "${colors.redNormal}"

  # Network Graph
  theme[upload_start] = "${colors.cyanBright}"
  theme[upload_mid]   = "${colors.cyanNormal}"
  theme[upload_end]   = "${colors.blueNormal}"
  #
  theme[download_start] = "${colors.blueNormal}"
  theme[download_mid]   = "${colors.redBright}"
  theme[download_end]   = "${colors.redNormal}"


  # --\[Menu Highlight]/--
  theme[selected_bg] = "${colors.blueNormal}"
  theme[selected_fg] = "${colors.whiteBright}"
  theme[inactive_fg] = "${colors.blackBright}"


  # --\[Misc]/--
  # Section divider line and small box
  theme[div_line]  = "${colors.blackBright}"
  # Minimal Graph color
  theme[proc_misc] = "${colors.cyanNormal}"
  '';


# --\[ Clipse Theme ]/--
  clipseTheme = pkgs.writeText "custom_theme.json" ''
  {
    "useCustomTheme": true,

    "DimmedDesc":         "${colors.blackBright}",
    "DimmedTitle":        "${colors.blackBright}",
    "FilteredMatch":      "${colors.whiteNormal}",
    "NormalDesc":         "${colors.whiteNormal}",
    "NormalTitle":        "${colors.whiteNormal}",
    "SelectedDesc":       "${colors.blueNormal}",
    "SelectedTitle":      "${colors.blueBright}",
    "SelectedBorder":     "${colors.redBright}",
    "SelectedDescBorder": "${colors.redNormal}",
    "TitleFore":          "${colors.whiteNormal}",
    "Titleback":          "${colors.foreground}",
    "StatusMsg":          "${colors.cyanNormal}",
    "PinIndicatorColor":  "${colors.cyanNormal}"
  }
  '';


# --\[ Fcitx Theme ]/--
  fcitx5Theme = pkgs.writeText "theme.conf" ''
[Metadata]
Name=Cryonix
Version=1
Author=Kato Kaizukata
Description=Cryonix Theme
ScaleWithDPI=True


[InputPanel]
Font=Terminess Nerd Font Propo 14
NormalColor=${colors.whiteNormal}
HighlightCandidateColor=${colors.whiteNormal}
HighlightColor=${colors.whiteNormal}
HighlightBackgroundColor=${colors.whiteBright}
PageButtonAlignment=Last Candidate


[InputPanel/TextMargin]
Left=6
Right=6
Top=6
Bottom=6


[InputPanel/ContentMargin]
Left=2
Right=2
Top=2
Bottom=2


[InputPanel/Background]
Color=${colors.background}
BorderColor=${colors.foreground}
BorderWidth=2


[InputPanel/Background/Margin]
Left=2
Right=2
Top=2
Bottom=2


[InputPanel/Highlight]
Color=${colors.redBright}


[InputPanel/Highlight/Margin]
Left=5
Right=5
Top=5
Bottom=5


[InputPanel/PrevPage]
Image=prev.png


[InputPanel/PrevPage/ClickMargin]
Left=5
Right=5
Top=4
Bottom=4


[InputPanel/NextPage]
Image=next.png


[InputPanel/NextPage/ClickMargin]
Left=6
Right=6
Top=4
Bottom=4


[Menu]
NormalColor=${colors.foreground}
HighlightCandidateColor=${colors.foreground}


[Menu/Background]
Color=${colors.background}
BorderColor=${colors.foreground}
BorderWidth=2


[Menu/Background/Margin]
Left=2
Right=2
Top=2
Bottom=2


[Menu/ContentMargin]
Left=2
Right=2
Top=2
Bottom=2


[Menu/CheckBox]
Image=radio.png


[Menu/SubMenu]
Image=arrow.png


[Menu/Highlight]
Color=${colors.blackBright}


[Menu/Highlight/Margin]
Left=5
Right=5
Top=5
Bottom=5


[Menu/Separator]
Color=${colors.foreground}


[Menu/CheckBox]
Image=radio.png


[Menu/SubMenu]
Image=arrow.png


[Menu/TextMargin]
Left=5
Right=5
Top=5
Bottom=5


[AccentColorField]
0=Input Panel Border
1=Input Panel Highlight Candidate Background
2=Input Panel Highlight
3=Menu Border
4=Menu Separator
5=Menu Selected Item Background
  '';


# --\[ Midnight Commander Theme ]/--
  mcTheme = pkgs.writeText "cryonix.ini" ''
  [skin]
    description = Cryonix implement

  [Lines]
    horiz = ─
    vert = │
    lefttop = ┌
    righttop = ┐
    leftbottom = └
    rightbottom = ┘
    topmiddle = ┬
    bottommiddle = ┴
    leftmiddle = ├
    rightmiddle = ┤
    cross = ┼
    dhoriz = ─
    dvert = │
    dlefttop = 🮣
    drighttop = 🮢
    dleftbottom = 🮡
    drightbottom = 🮠
    dtopmiddle = ┬
    dbottommiddle = ┴
    dleftmiddle = ├
    drightmiddle = ┤

  [core]
    _default_ = lightgray;none
    selected = lightgray;blue
    marked = brightred;black
    markselect = brightred;blue
    gauge = black;brightred
    input = blue;black
    inputunchanged = gray;black
    inputmark = black;lightgray
    disabled = gray;black
    reverse = blue;black
    commandlinemark = black;lightgray
    header = lightgray;black
    inputhistory =
    commandhistory =
    shadow = gray;black

  [dialog]
    _default_ = lightgray;none
    dfocus = lightgray;blue
    dhotnormal = brightblue;none
    dhotfocus = brightred;blue
    dtitle = brightblue;black

  [error]
    _default_ = red;none
    errdfocus = black;red
    errdhotnormal = brightred;none
    errdhotfocus = brown;red
    errdtitle = blue;none

  [filehighlight]
    directory = blue;
    executable = brightcyan;
    symlink = gray;
    hardlink =
    stalelink = brightred;
    device = brightmagenta;
    special = gray;
    core = red;
    temp = gray;
    archive = magenta;
    doc = lightgray;
    source = brightcyan;
    media = green;
    graph = cyan;
    database = brightred;

  [menu]
    _default_ = lightgray;none
    menusel = lightgray;blue
    menuhot = brightblue;black
    menuhotsel = black;blue
    menuinactive = brightblue;color234

  [popupmenu]
    _default_ = lightgray;none
    menusel = lightgray;blue
    menutitle = lightgray;black

  [buttonbar]
    hotkey = blue;color235
    button = lightgray;color235

  [statusbar]
    _default_ = blue;color236

  [help]
    _default_ = lightgray;black
    helpitalic = red;black
    helpbold = brown;black
    helplink = blue;black
    helpslink = lightgray;blue
    helptitle = brown;black

  [editor]
    _default_ = lightgray;black
    editbold = brown;blue
    editmarked = black;cyan
    editwhitespace = brightblue;blue
    editnonprintable = ;black
    editlinestate = white;cyan
    bookmark = white;red
    bookmarkfound = black;green
    editrightmargin = brightblue;black
    editframe = gray;
    editframeactive = lightgray;
    editframedrag = brightblue;

  [viewer]
    _default_ = lightgray;black
    viewbold = brown;blue
    viewunderline = brightred;blue
    viewselected = brown;cyan

  [diffviewer]
    added = white;brown
    changedline = blue;cyan
    changednew = red;cyan
    changed = white;cyan
    removed = white;red
    error = red;lightgray

  [widget-panel]
    sort-up-char = ↑
    sort-down-char = ↓
    hiddenfiles-show-char = •
    hiddenfiles-hide-char = ○
    history-prev-item-char = «
    history-next-item-char = »
    history-show-list-char = ^
    filename-scroll-left-char = «
    filename-scroll-right-char = »

  [widget-editor]
    window-state-char = ↕
    window-close-char = ✕
  '';


# --\[ Btop Theme Package ]/--
  cryonix-fcitx5 = pkgs.stdenvNoCC.mkDerivation {
    pname        = "fcitx5-cryonix";
    version      = "1.0";
    src          = ./assets;
    installPhase = ''
      runHook preInstall

      mkdir -pv $out/share/fcitx5/themes/Cryonix

      cp -v ${fcitx5Theme} $out/share/fcitx5/themes/Cryonix/theme.conf
      cp -v ./fcitx5/*.png $out/share/fcitx5/themes/Cryonix/

      runHook postInstall
    '';
    meta = with lib; {
      description = "Cryonix theme for Fcitx5";
      license     = licenses.gpl3;
      maintainers = with maintainers; [ Kato_Kaizukata ];
      platforms   = platforms.all; 
    };
  };


# --\[ Scripts ]/--
  scriptInit = ''
  #!/bin/sh

  mkdir -p $HOME/.local/share/mc/skins

  cp -r ${btopTheme}   $HOME/.config/btop/themes/cryonix.theme
  cp -r ${clipseTheme} $HOME/.config/clipse/custom_theme.json
  cp -r ${mcTheme}     $HOME/.local/share/mc/skins/cryonix.ini
  '';
  scriptUnin = ''
  #!/bin/sh

  rm $HOME/.config/btop/themes/cryonix.theme
  rm $HOME/.config/clipse/custom_theme.json
  rm $HOME/.local/share/mc/skins/cryonix.ini
  '';
  scriptReload = ''
  #!/bin/sh

  pkill swaync && swaync & disown
  pkill waybar && waybar & disown
  '';


in {

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      cryonix-fcitx5
    ];

    i18n.inputMethod.fcitx5.addons = [ cryonix-fcitx5 ];

    programs.bash.shellAliases = {
      cryonix-init      = scriptInit;
      cryonix-uninstall = scriptUnin;
      cryonix-reload    = scriptReload;
    };
  };
}
