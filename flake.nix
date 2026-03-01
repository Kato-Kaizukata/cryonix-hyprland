{
  description = "Cryonix Theme sets for NixOS";


  outputs = { ... }: {
    nixosModules.default = import ./default.nix;
  };
}
