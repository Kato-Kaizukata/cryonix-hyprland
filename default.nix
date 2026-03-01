
{ config, lib, pkgs, ... }:
let
# --\[ Config ]/--
  cfg = config.cryonix;
# --\[ Palette ]/--
  colors = {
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


# --\[ Neovim Config ]/--
  nvimCustomRC = pkgs.writeText "init.vim" ''
  lua << END
    vim.cmd("highlight clear")
    vim.o.number = true
    vim.o.scrolloff = 2

    local function hl(group, opts)
      vim.api.nvim_set_hl(0, group, opts)
    end

    -- UI Highlight
    hl("Comment",      { ctermfg = 8, italic = true })
    hl("Constant",     { ctermfg = 13 })
    hl("Directory",    { ctermfg = 6  })
    hl("LineNr",       { ctermfg = 4  })
    hl("CursorLineNr", { ctermfg = 12 })
    hl("MoreMsg",      { ctermfg = 2  })
    hl("Pmenu",        { ctermbg = 236, ctermfg = 7 })
    hl("PmenuSel",     { ctermbg = 4,   ctermfg = 0 })
    hl("PmenuThumb",   { ctermbg = 12 })
    hl("Question",     { ctermfg = 2  })
    hl("Special",      { ctermfg = 11 })
    hl("StatusLine",   { ctermbg = 4  })
    hl("StatusLineNC", { ctermbg = 4  })
    hl("Title",        { ctermfg = 12 })
    hl("Type",         { ctermfg = 10 })
    hl("WarningMsg",   { ctermfg = 9  })

    require("clangd_extensions").setup()

    require("lspconfig").nixd.setup({
      cmd = { "nixd" },
      settings = {
        nixd = {
          nixpkgs = {
            expr = "import <nixpkgs> { }",
          },
          formatting = {
            command = { "nixfmt" },
          },
          options = {
            nixos = {
              expr = '(builtins.getFlake ("git+file://" + toString ./.)).nixosConfigurations.k-on.options',
            },
          },
        },
      },
    })

    require('lualine').setup({
      options = {
        theme = 'cryonix_line', 
        component_separators = { left = '', right = '' },
        section_separators   = { left = '', right = '' },
      },
    })

    vim.keymap.set("n", "<C-n>", vim.cmd.NvimTreeToggle, { silent = true })
  END
  '';
  nvimPluginBufferline = pkgs.writeText "bufferline.lua" ''
  require("bufferline").setup({
    options = {
      themeable = true,
      offsets = {
	{
	  filetype = "NvimTree",
	  text = "File Explorer",
	  text_align = "left",
	  separator = true
	}
      },
      separator_style = 'slant',
    },
  })

  local function hl(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- Highlight Override
  hl("BufferLineBackground",           { ctermbg = 235 })
  hl("BufferLineBufferSelected",       { ctermfg = 12  })
  hl("BufferLineCloseButton",          { ctermbg = 235 })
  hl("BufferLineCloseButtonVisible",   { ctermbg = 235 })
  hl("BufferLineFill",                 { ctermbg = 235 })
  hl("BufferLineSelected",             { ctermfg = 4   })
  hl("BufferLineSeparator",            { ctermbg = 235, ctermfg = 235 })
  hl("BufferLineSeparatorSelected",    { ctermfg = 235 })
  hl("BufferLineSeparatorVisible",     { ctermfg = 235 })
  hl("BufferLineTabSelected",          { ctermfg = 4   })
  hl("BufferLineTabSeparator",         { ctermbg = 235, ctermfg = 235 })
  hl("BufferLineTabSeparatorSelected", { ctermfg = 235 })
  hl("BufferLineWarning",              { ctermfg = 1   })
  ''; 
  nvimPluginCMP = pkgs.writeText "cmp.lua" ''
  local capabilities = require('cmp_nvim_lsp').default_capabilities()
  local cmp = require'cmp'
  cmp.setup({
    mapping = ({
      ['<C-Up>']    = cmp.mapping.select_prev_item(),
      ['<C-Down>']  = cmp.mapping.select_next_item(),
      ['<C-Space>'] = cmp.mapping.complete(),
      ['<C-e>']     = cmp.mapping.abort(),
      ['<CR>']      = cmp.mapping.confirm({ select = true }),
    }),
    snippet = {
      expand = function(args)
        require('luasnip').lsp_expand(args.body)
      end,
    },
    sources = cmp.config.sources({
      { name = 'buffer' },
      { name = 'luasnip' },
      { name = 'nvim_lsp' },
    }),
  })
  '';
  nvimPluginNvimtree = pkgs.writeText "nvim-tree.lua" ''
  require("nvim-tree").setup({
    view = {
      cursorline = false,
      debounce_delay = 60,
    },
    renderer = {
      icons = {
        glyphs = { bookmark = "󰫃" },
        symlink_arrow = "󰄾",
        web_devicons  = { folder = { enable = true }},
      },
    },
  })

  local function hl(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  hl("NvimTreeNormal",       { ctermbg = 234 })
  hl("NvimTreeWinSeparator", { ctermfg = 5   })
  '';
  nvimCryonix = pkgs.writeText "cryonix_line.lua" ''
  -- Copyright (c) 2026 Kato Kaizukata
  -- GPL3 License
  -- stylua: ignore
  local cryonix = {
    normal = {
      a = { bg = '${colors.blueNormal}',  fg = '${colors.whiteNormal}' },
      b = { bg = '${colors.foreground}',  fg = '${colors.blueNormal}'  },
      c = { bg = '${colors.foreground}',  fg = '${colors.whiteNormal}' },
    },
    inactive = {
      a = { bg = '${colors.blueNormal}',  fg = '${colors.whiteNormal}' },
      b = { bg = '${colors.foreground}',  fg = '${colors.blueNormal}'  },
      c = { bg = '${colors.foreground}',  fg = '${colors.whiteNormal}' },
    },
    command = { a = { bg = '${colors.cyanBright}',    fg = '${colors.blackNormal}' }},
    insert  = { a = { bg = '${colors.redNormal}',     fg = '${colors.whiteNormal}' }},
    visual  = { a = { bg = '${colors.magentaNormal}', fg = '${colors.whiteBright}' }},
  }

  return cryonix
  '';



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
      template = ' {{ .HEAD }}{{if .BranchStatus }} {{ .BranchStatus }}{{ end }}{{ if .Working.Changed }}  {{ .Working.String }}{{ end }}{{ if and (.Staging.Changed) (.Working.Changed) }} |{{ end }}{{ if .Staging.Changed }}  {{ .Staging.String }}{{ end }} '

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


# --\[ Tmux Config ]/--
  tmuxConfig = pkgs.writeText "tmux.conf" ''
  # 256 color
    set -g default-terminal "alacritty"
    set-option -sa terminal-overrides ",alacritty*:Tc" 

  # Bar position
    set-option -g status-position bottom

  # Input
    set -g mouse on

  # Plugin
    set -g @emulate-scroll-for-no-mouse-alternate-buffer on
    set -g @scroll-without-changing-pane on

  # Statusbar style
    set -g status-interval 1
    set -g status on
    set -g status-justify centre
    set -g status-style "bg=${colors.foreground},fg=#FFFFFF"

  # Statusbar Left
    set -g status-left "#[bg=${colors.blueNormal},fg=${colors.background}]  #H  #[bg=${colors.cyanBright},fg=${colors.blueNormal}]#[bg=${colors.cyanBright},fg=${colors.background}]  #W*  #[bg=${colors.foreground},fg=${colors.cyanBright}]"
    set -g status-left-length 50

  # Statusbar Right
    set -g status-right "#[bg=${colors.cyanBright},fg=${colors.foreground}]#[bg=${colors.cyanBright},fg=${colors.background}] %H:%M:%S  #[bg=${colors.cyanBright},fg=${colors.blueNormal}]#[bg=${colors.blueNormal},fg=${colors.background}]  %d-%m-%Y  "
    set -g status-right-length 50

  # Windows
    set -g window-status-format "#[fg=${colors.redNormal}] #I:#W* "
    set -g window-status-current-format "#[fg=${colors.redBright}] #I:#W* "
  '';


in { # <<\\ Options //>>--------------------------------------------

  imports = [
    ./theme.nix
    ./fragments/alacritty.nix
    ./fragments/desktop.nix
    ./fragments/wofi.nix
  ];


  options.cryonix = {
    enable = lib.mkEnableOption "Enable Cryonix Theme set";

    alacritty.enable = lib.mkOption {
      default        = true;
      description    = "Enable Cryonix Theme for Alacritty";
      type           = lib.types.bool;
    };

    console.enable = lib.mkOption {
      default      = true;
      description  = "Enable Cryonix Console Theme palette";
      type         = lib.types.bool;
    };

    desktop.enable = lib.mkOption {
      default      = true;
      description  = "Enable Desktop sets Themed with Cryonix style";
      type         = lib.types.bool;
    };

    neovim.enable = lib.mkOption {
      default     = true;
      description = "Enable Cryonix Theme in Neovim along with set of plugins";
      type        = lib.types.bool;
    };

    oh-my-posh.enable = lib.mkOption {
      default         = true;
      description     = "Enable Cryonix Oh-My-Posh Prompt theme";
      type            = lib.types.bool;
    };

    tmux.enable   = lib.mkOption {
      default     = true;
      description = "Enable Cryonix Theme or Tmux";
      type        = lib.types.bool;
    };

    wofi.enable   = lib.mkOption {
      default     = false;
      description = "Enable Cryonix Theme for Wofi";
      type        = lib.types.bool;
    };

    yazi.enable   = lib.mkOption {
      default     = false;
      description = "Enable Cryonix Theme for Yazi";
      type        = lib.types.bool;
    };
  };


  config = lib.mkIf cfg.enable {  
  # --\[ Console ]/--
    console = lib.mkIf config.cryonix.console.enable {
      colors = [
        "000000"  "0053ff"  "5cc2d6"  "94c7d1"  "5c85d6"  "2952a3"  "5ca4d6"  "d5dff4"
        "000000"  "3377ff"  "586475"  "657283"  "838c96"  "1e3c7a"  "939aa1"  "ecf0f6"
      ];
      font = "${pkgs.terminus_font}/share/consolefonts/ter-p28n.psf.gz";
      packages = with pkgs; [ terminus_font ];
    };
  # --\[ End of Console ]/--

  # --\[ Environment ]/--
    environment = {
      systemPackages = with pkgs; [
      # [ Library ]
        gtk3.dev
        nixd                     # Nix Language server
        sassc                    # Libsass frontend
      # ueberzug
      # [ Theme ]
        oh-my-posh               # Prompt Theme engine
      # [ Wayland ]
      # mako                     # Minimal Wayland Notification
        terminal-colors          # XTerm Color viewer
        wbg                      # Wayland Background
      ];

      sessionVariables = {
        MOZ_ENABLE_WAYLAND = 1;
        NIXOS_OZONE_WL = 1;
      };

      variables = lib.mkIf cfg.alacritty.enable {
        TERMINAL = "alacritty";
      };
    };

  # --\[ Fonts ]/--
    fonts = {
      enableDefaultPackages = true;
      packages = with pkgs; [
        ipaexfont
        nerdfonts
        noto-fonts-cjk
      ];
    };
  # --\[ End of Fonts ]/--

  # --\[ Programs ]/--
    programs = {
    # [ Desktop ]
      dconf = lib.mkIf cfg.desktop.enable {
        enable = true;
          profiles.user.databases = [
          {
            settings."org/gnome/desktop/interface" = {
              cursor-theme = "Fluent-dark";
              color-scheme = "prefer-dark";
              gtk-theme    = "Materia-dark";
              icon-theme   = "Fluent-dark";
              font-name          = "Terminess Nerd Font Propo 12";
              document-font-name = "Terminess Nerd Font Propo 12";
              monospace-font-name = "Terminess Nerd Font Mono 12";
            };
          }
        ];
      };
      hyprland = lib.mkIf cfg.desktop.enable { enable = true; };
      hyprlock = lib.mkIf cfg.desktop.enable { enable = true; };
      waybar   = lib.mkIf cfg.desktop.enable { enable = true; };

    # [ Oh-My-Posh ]
      bash = lib.mkIf cfg.oh-my-posh.enable {
        promptInit = ''eval "$(oh-my-posh init bash -c ${ompConfig})"'';
      };

    # [ Neovim ]
      neovim = lib.mkIf cfg.neovim.enable {
        configure = {
          customRC = nvimCustomRC;
	  packages.myVimPackage = with pkgs.vimPlugins; { start = [
            bufferline-nvim
            clangd_extensions-nvim
            cmp-buffer
            cmp_luasnip
            cmp-nvim-lsp
            lualine-nvim
            luasnip
            nvim-cmp
            nvim-lspconfig
            nvim-tree-lua
            nvim-treesitter.withAllGrammars
          ];};
	};
	runtime = {
	  "after/plugin/bufferline.lua".text         = nvimPluginBufferline;
          "after/plugin/cmp.lua".text                = nvimPluginCMP;
	  "after/plugin/nvim-tree.lua".text          = nvimPluginNvimtree;
	  "lua/lualine/themes/cryonix_line.lua".text = nvimCryonix;
	};
        defaultEditor = true;
        enable        = true;
        viAlias       = true;
        vimAlias      = true;
      };

    # [ Tmux ]
      tmux = lib.mkIf cfg.tmux.enable {
        clock24     = true;
        enable      = true;
        escapeTime  = 0;
	extraConfig = tmuxConfig;
        keyMode     = "vi";
        plugins     = [ pkgs.tmuxPlugins.better-mouse-mode ];
      };

    # [ Yazi ]
      yazi = lib.mkIf cfg.yazi.enable {
        enable = true;
	settings.theme = {
          status = {
            separator_open  = "";
            separator_close = "";

          # Mode
            mode_normal = { bg = "blue";      bold = true; };
            mode_select = { bg = "lightred";  bold = true; };
            mode_unset  = { bg = "cyan";      bold = true; };

          # Progress
            progress_label  = { bold = true; };
            progress_normal = { bg = "black";  fg = "blue"; };
            progress_error  = { bg = "black";  fg = "lightred"; };
          };
        };
      };
    };
  # --\[ End of Programs ]/--

  # --\[ Qt ]/--
    qt = lib.mkIf cfg.desktop.enable {
      enable = true;
      platformTheme = "gnome";
      style  = "adwaita-dark";
    };
  # --\[ End of Qt ]/--
   
  # --\[ Services ]/--
    services = lib.mkIf cfg.desktop.enable {
      displayManager.enable = true;

      xserver.enable = true;
      xserver.displayManager.gdm.enable = true;
      xserver.excludePackages = [ pkgs.xterm ];
    };
  # --\[ End of Services ]/--

  # --\[ XDG ]/--
    xdg.portal = lib.mkIf cfg.desktop.enable {
      enable = true;
      config.common.default = ["hyprland"];
      extraPortals = with pkgs; [
        xdg-desktop-portal-gtk
        xdg-desktop-portal-hyprland
      ];
      wlr.enable = true;
    };
  # --\[ End of XDG ]/--
  };
}
