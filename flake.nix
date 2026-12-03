{
  description = "dex - Docker Exec helper for quick container access";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
    in {
      packages = nixpkgs.lib.genAttrs systems (system:
        let pkgs = nixpkgs.legacyPackages.${system};
        in {
          # docker is expected on the host: the daemon is a system service.
          default = pkgs.stdenvNoCC.mkDerivation {
            pname = "dex";
            version = self.shortRev or self.dirtyShortRev or "dev";
            src = self;
            dontBuild = true;
            installPhase = "install -Dm755 dex $out/bin/dex";
            meta = {
              description = "Docker Exec helper for quick container access";
              homepage = "https://github.com/madLinux7/dex";
              license = pkgs.lib.licenses.mit;
              mainProgram = "dex";
            };
          };
        });
    };
}
