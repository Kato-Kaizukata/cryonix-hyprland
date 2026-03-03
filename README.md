# cryonix
This is an Icy Blue Theme sets for NixOS 24.05, forming lightweight Desktop Environment (kind of).  

![fastfetch](visuals/fastfetch.png)

  
## Installation
To use this, import this through your flake.nix inputs. and then refer the module.  
For example:
```
{
  inputs = {
  # by adding this into inputs
    cryonix.url = "git+https://codeberg.org/Kato_Kaizukata/cryonix.git";

    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.05";
  };

  
# mention the inputs here
  outputs = { cryonix, nixpkgs, ... }:
  let
  
    system = "x86_64-linux";
    pkgs   = import nixpkgs { inherit system; };
    
  in {
    nixosConfiguration.nixos = nixpkgs.lib.nixosSystem {
      inherit system;
      modules = [
      # import the module here
        cryonix.nixosModules.default
        ./configuration.nix
        {
        # and then enable it here or anywhere within "inputs"
          cryonix.enable = true;
        }
      ];
    };
  };
}
```
After this step is done, please add `exec-once = waybar &` into your hyprland.conf,  
or if you haven't using Hyprland beforehand, copy and run this command:
```
mkdir -p $HOME/.config/hypr && \
wget https://codeberg.org/Kato_Kaizukata/cryonix/raw/branch/main/config/hyprland.conf -O $HOME/.config/hypr/hyprland.conf
```
and then do `sudo nixos-rebuild switch`, re-login/reboot, and then do `$ cryonix-init`.  
For transparency, this is what `cryonix-init` do: [scriptInit](https://codeberg.org/Kato_Kaizukata/cryonix/src/commit/072d922c682652ed5639f76b3cd2025e2725df5a/fragments/packages.nix#L427)  
Available Option:  
```
cryonix.enable             # default = false
cryonix.alacitty.enable    # default = true
cryonix.console.enable     # default = true
cryonix.desktop.enable     # default = true
cryonix.neovim.enable      # default = true
cryonix.oh-my-posh.enable  # default = true
cryonix.tmux.enable        # default = true
cryonix.wofi.enable        # default = false
cryonix.yazi.enable        # default = false
```
> `yazi` are disabled by default since there not much to modify, at least in NixOS 24.05...

If you want to customize the color, you can use this option to modify the palette:
```
cryonix.palette = {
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
```
> *Note: console color palette is hardcoded in `default.nix` at the moment, as the palette is a bit different from terminal emulator.* 

To uninstall the installed themes for `btop`,`clipse`,`mc`, do `$ cryonix-uninstall`.  
or just copy the following command instead:
```
rm $HOME/.config/btop/themes/cryonix.theme
rm $HOME/.config/clipse/custom_theme.json
rm $HOME/.local/share/mc/skins/cryonix.ini
```
  
  
## Screenshots
### Btop
![Btop](visuals/btop.png)  
### Clipse
![Clipse](visuals/clipse.png)  
### Fcitx5
![Fcitx5](visuals/fcitx5.png)  
Firefox theme: [Mozilla Addons](https://addons.mozilla.org/en-US/firefox/addon/cryonix/)
### Midnight Commander in Tmux
![MC-in-Tmux](visuals/mc-in-tmux.png)  
### Neovim
![Neovim](visuals/neovim.png)  