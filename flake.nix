{
  description = "Cryonix Theme sets for Hyprland, NixOS";


  outputs = { ... }: {
    nixosModules.default = import ./default.nix;
  };
}
