
{
  description = "TDDC73 Lab 2 - Flutter development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
      };
    in {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          flutter
          jdk17
          git
          curl
          unzip
        ];

        JAVA_HOME = "${pkgs.jdk17}";

        shellHook = ''
          echo "TDDC73 Lab 2 development environment"
          echo "Flutter: $(flutter --version | head -n 1)"
          echo "Dart: $(dart --version 2>&1)"
        '';
      };
    };
}
