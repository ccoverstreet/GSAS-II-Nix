{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
  };

  outputs = inputs: {
    packages = builtins.mapAttrs (system: pkgs: 
    let
      version = "v5.11.2";
      src = pkgs.fetchFromGitHub {
        owner = "AdvancedPhotonSource";
        repo = "GSAS-II";
        tag = version;
        hash = "sha256-xebKbTyehWDgkhZig6RwD1VygwDxZ6YTW3VC/H7wR88=";
      };
    in
    {
      default = pkgs.python3Packages.buildPythonApplication rec {
        inherit src version;
        pname = "GSAS-II";
        pyproject = true;

        build-system = with pkgs.python3Packages; [
          meson-python
          cython
          ninja
          numpy
          tomli
          pkgs.gfortran
        ];

        dependencies = with pkgs.python3Packages; [
          scipy
          pycifrw
          wxpython
          matplotlib
          pyopengl
        ];

      };
    }) inputs.nixpkgs.legacyPackages;
  };
}
