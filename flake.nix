{
  description = "Cryonix Theme sets for NixOS";


  outputs = { ... }: {
    nixosModules.cryonix = import ./default.nix;
  };
}
