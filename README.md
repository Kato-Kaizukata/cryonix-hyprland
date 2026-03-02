# cryonix
This is an Icy Blue Theme sets for NixOS 24.05, forming lightweight Desktop Environment. (sort of)  

![fastfetch](visuals/fastfetch.png)

## Installation
To use this, import this through your flake.nix inputs. and then refer the module.  
for example:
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
After this step is done, please do `sudo nixos-rebuild switch`, re-login/reboot, and then do `$ cryonix-init`.  
