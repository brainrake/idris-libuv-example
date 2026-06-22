{
  description = "Idris libuv example";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = { self, nixpkgs, ... }: {

    packages.x86_64-linux.idris-libuv-example = nixkpgs.legacyPackages.x86_64-linux.idris2Package;
  };
}
