{
  description = "NUS Beamer Theme Examples and Templates";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";

    beamercolorthemenus = {
      url = "github:arifer612/beamercolorthemenus";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    beamerthemenus = {
      url = "github:arifer612/beamerthemenus";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];

      perSystem = { pkgs, inputs', ... }:
        let
          tex = pkgs.texliveFull.withPackages (ps: with ps; [
            beamer
            inputs'.beamercolorthemenus.packages.default
            inputs'.beamerthemenus.packages.default
          ]);
        in
        {
          packages = {
            example = pkgs.stdenvNoCC.mkDerivation {
              pname = "beamer-nus-examples";
              version = "1.0.0";

              src = ./.;

              nativeBuildInputs = [
                tex
              ] ++ (with pkgs; [
                gnumake
                bash
              ]);

              buildPhase = ''
                runHook prebuild
                make V=1 all
                runHook postBuild
              '';

              installPhase = ''
                runHook preInstall

                mkdir -p $out
                install -Dm644 build/example.pdf $out/example.pdf

                runHook postInstall
              '';
            };
          };
        };
    };
}
