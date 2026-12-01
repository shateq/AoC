{
  description = "Ocaml dune build for nix";

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    systems.url = "github:nix-systems/default";

    # nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable-small";
    nixpkgs.url = "github:NixOS/nixpkgs";
  };

  outputs = inputs@{ self, ... }:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      systems = import inputs.systems;

      perSystem = { pkgs, ... }:
        let
          inherit (pkgs) ocamlPackages;
        in {
          packages.default = ocamlPackages.buildDunePackage {
            pname = "advent";
            version = "2026";
            duneVersion = "3";
            src = self.outPath;

            # Executables
            # nativeBuildInputs = [];

            #buildInputs = [];

            # OCaml dependencies required for project
            #propagatedBuildInputs = with ocamlPackages; [
            # Jane Street
            # ocamlPackages.base
            # ocamlPackages.core
            # ocamlPackages.core_unix
            #];
          };

          devShells.default = pkgs.mkShell {
            buildInputs = with pkgs.ocamlPackages; [
              pkgs.dune
              ocaml
              ocaml-lsp
              ocamlformat
              utop
            ];

            shellHook = ''
              echo nix shell loaded
              exec fish'';
          };
        };
    };
}
