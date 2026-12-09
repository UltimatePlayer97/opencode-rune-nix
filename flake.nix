{
  description = "OpenCode (Rune) Desktop nix flake";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      version = "0.0.0-dev-563";
      hashes = {
        x86_64-linux  = "sha256-zfUO6aAOw5Fg7/yDVgp9bhHDZ+MP6QXcjgyJb+4aAJY=";
        aarch64-linux = "sha256-g2aMG4xgBi33LwS5au4RihwIhuOUaWxnLy34u0dyHjE=";
      };

      archOf = { x86_64-linux = "x64"; aarch64-linux = "arm64"; };
      pname = "opencode-rune";
      systems = builtins.attrNames archOf;
      forAll = f: nixpkgs.lib.genAttrs systems (s: f s nixpkgs.legacyPackages.${s});
    in {
      packages = forAll (system: pkgs:
        let
          file = "OpenCode-Rune-${version}-linux-${archOf.${system}}.AppImage";
          src = pkgs.fetchurl {
            name = file;
            url = "https://github.com/anomalyco/opencode-rune/releases/download/v${version}/${file}";
            hash = hashes.${system};
          };
          extracted = pkgs.appimageTools.extract { inherit pname version src; };
        in {
          inherit extracted;
          default = pkgs.appimageTools.wrapType2 {
            inherit pname version src;
            extraPkgs = p: with p; [
              vulkan-loader
              libGL
              wayland
              libxkbcommon
              libx11
              libxcursor
              libxi
              libxrandr
              libxcb
              fontconfig
              freetype
              alsa-lib
              openssl
            ];
            extraInstallCommands = ''
              install -Dm444 ${extracted}/*.desktop -t $out/share/applications
              install -Dm444 ${extracted}/*.png -t $out/share/pixmaps || true
            '';
            meta = {
              description = "OpenCode (Rune) desktop client";
              homepage = "https://github.com/anomalyco/opencode-rune";
              license = pkgs.lib.licenses.mit;
              mainProgram = "opencode-rune";
              platforms = systems;
            };
          };
        });

      apps = forAll (system: pkgs: {
        default = {
          type = "app";
          program = "${self.packages.${system}.default}/bin/opencode-rune";
        };
      });
    };
}
