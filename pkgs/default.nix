# Overlay with packages that aren't in nixpkgs.
final: prev: {
  pragmasevka = final.callPackage ./pragmasevka.nix { };
  rex-app = final.callPackage ./rex-app.nix { };
}
