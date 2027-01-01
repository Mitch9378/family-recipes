{
  description = "CookCLI development environment for the recipes site";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { nixpkgs, ... }:
    let
      cookcliVersion = "0.45.0";
      systems = [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-linux"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
      cookcliFor = system:
        let
          pkgs = import nixpkgs { inherit system; };
          release = {
            "aarch64-darwin" = {
              asset = "macos-aarch64";
              hash = "c555eef8909327f97afa943a83bf0cae3bd04d121c9b9f9d1637eb4477e4377d";
            };
            "aarch64-linux" = {
              asset = "linux-aarch64-musl";
              hash = "f8cd875609ca17855782b83ce4faa2f3179c1bd9a62bd57ae742537246aa5c43";
            };
            "x86_64-linux" = {
              asset = "linux-x86_64-gnu";
              hash = "b7305f54ef9c0e4f9e1758a5ec27b02e77abdc556a3dfdd0459bd529c77ad2cb";
            };
          }.${system};
          archive = "cook-${cookcliVersion}-${release.asset}.tar.gz";
        in
        pkgs.stdenvNoCC.mkDerivation {
          pname = "cookcli";
          version = cookcliVersion;
          src = pkgs.fetchurl {
            url = "https://github.com/cooklang/cookcli/releases/download/v${cookcliVersion}/${archive}";
            sha256 = release.hash;
          };
          dontUnpack = true;
          dontConfigure = true;
          dontBuild = true;
          nativeBuildInputs = [ pkgs.gnutar ];
          installPhase = ''
            runHook preInstall
            mkdir -p "$out/bin"
            tar -xzf "$src" -C "$out/bin" cook
            chmod +x "$out/bin/cook"
            runHook postInstall
          '';
          meta.mainProgram = "cook";
        };
    in
    {
      packages = forAllSystems (system:
        let
          cookcli = cookcliFor system;
        in
        {
          inherit cookcli;
          default = cookcli;
        }
      );

      devShells = forAllSystems (system: {
        default = nixpkgs.legacyPackages.${system}.mkShell {
          packages = [ (cookcliFor system) ];
        };
      });
    };
}
