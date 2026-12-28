{
  description = "CLI-Escape-Nix (castle-escape.py) flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
      pkgsFor = system: import nixpkgs { inherit system; };
    in
    {
      apps = forAllSystems (system:
        let
          pkgs = pkgsFor system;
          python = pkgs.python3;
          launcher = pkgs.writeShellScriptBin "castle-escape" ''
            exec ${python}/bin/python ${self}/castle_escape.py "$@"
          '';
        in
        {
          default = {
            type = "app";
            program = "${launcher}/bin/castle-escape";
          };
        });

      devShells = forAllSystems (system:
        let
          pkgs = pkgsFor system;
        in
        {
          default = pkgs.mkShell {
            packages = [ pkgs.python3 ];
          };
        });
    };
 }
