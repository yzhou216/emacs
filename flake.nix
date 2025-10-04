{
  description = "Build and run GNU Emacs";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      nixpkgs,
      flake-utils,
      ...
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };
        xorgDeps = with pkgs.xorg; [
          libXaw
          libXpm
        ];

        libDeps =
          xorgDeps
          ++ (with pkgs; [
            gnutls
            ncurses
            imagemagick
            gtk3
            libxext
            libjpeg
            libpng
            giflib
            libtiff
            tree-sitter
          ]);
      in
      {
        devShells.default = pkgs.mkShell {
          nativeBuildInputs = with pkgs; [
            pkg-config
            autoconf
          ];
          buildInputs = libDeps;
        };
      }
    );
}
