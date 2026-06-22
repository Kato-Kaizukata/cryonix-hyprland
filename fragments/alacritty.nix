
{ config, lib, pkgs, ... }:
let

  cfg = config.cryonix-hyprde;
  colors = cfg.palette;


# --\[ Oh-My-Posh Config ]/--
  ompConfig = pkgs.writeText "cryonix.omp.toml" ''
  #:schema https://raw.githubusercontent.com/JanDeDobbeleer/oh-my-posh/main/themes/schema.json

  version = 2
  console_title_template = '{{ .Folder }}'

  [[blocks]]
    type = 'prompt'
    alignment = 'left'

    [[blocks.segments]]
      type = 'os'
      style = 'diamond'
      foreground = 'p:void-text'
      background = 'p:crystal-top-end'
      trailing_diamond = ''
      template = ' {{ if .WSL }}WSL at {{ end }}{{.Icon}} '

      [blocks.segments.properties]
        nixos = ''

    [[blocks.segments]]
      type = 'text'
      style = 'diamond'
      foreground = 'p:crystal-text-dark'
      background = 'p:crystal-top-mid'
      trailing_diamond = ''
      template = ' {{ if .Env.IN_NIX_SHELL }}nix-shell{{ else }}{{ .UserName }}@{{ .HostName }}{{ end }} '

      [blocks.segments.properties]
        branch_icon = ''
        fetch_status = true
        fetch_upstream_icon = true
        fetch_worktree_icon = true

    [[blocks.segments]]
      type = 'path'
      style = 'plain'
      foreground = 'p:crystal-text-glow'
      background = 'transparent'
      template = ' {{ .Path }} '

      [blocks.segments.properties]
        folder_separator_icon = '/'
        style = 'full'

  [[blocks]]
    type = 'prompt'
    alignment = 'right'
    newline = false

    [[blocks.segments]]
      type = 'git'
      style = 'diamond'
      foreground = 'p:crystal-void-text'
      background = 'p:crystal-void-back'
      leading_diamond = ''
      trailing_diamond = ''
      template = ' "{{ .HEAD }}{{ if and (eq .Ahead 0) (eq .Behind 0) }} \u2261{{end}}{{ if gt .Ahead 0 }} \u2191{{.Ahead}}{{end}}{{ if gt .Behind 0 }} \u2193{{.Behind}}{{end}} {{ if .Working.Changed }}+{{ .Working.Added }} ~{{ .Working.Modified }} -{{ .Working.Deleted }} {{ end }}" '

  [[blocks]]
    type = 'prompt'
    alignment = 'left'
    newline = true

    [[blocks.segments]]
      type = 'executiontime'
      style = 'diamond'
      foreground = 'p:crystal-text-light'
      background = 'p:crystal-low-mid'
      trailing_diamond = ''
      template = ' {{ .FormattedMs }} 󰅂'

      [blocks.segments.properties]
        always_enabled = true
        style = 'round'

  [palette]
    crystal-low-end = 'lightRed'
    crystal-low-mid = 'magenta'
    crystal-text-dark = 'magenta'
    crystal-text-glow = 'lightCyan'
    crystal-text-light = 'lightCyan'
    crystal-top-end = 'blue'
    crystal-top-lit = 'lightCyan'
    crystal-top-mid = 'lightCyan'
    crystal-void-back = 'lightRed'
    crystal-void-text = 'white'
  '';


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

    programs.bash = lib.mkIf cfg.oh-my-posh.enable {
      promptInit = ''eval "$(oh-my-posh init bash -c ${ompConfig})"'';
    };

  };
}
