# Rex for Mac, unmodified from the vendor's signed DMG. It can't update itself
# in the Nix store; to update, change version, build and hash to match where
# https://blob.superlogical.com/download/rex-app/stable/latest.dmg redirects.
{ lib, stdenvNoCC, fetchurl, _7zz }:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "rex-app";
  version = "1.0.2";
  build = "2522";

  src = fetchurl {
    url = "https://dl.superlogical.com/public/rex-app/stable/Rex-${finalAttrs.version}-${finalAttrs.build}.dmg";
    hash = "sha256-PaYTcPZx25odogBC5N58baJo9bFQWD9DI1iiWbfkgh0=";
  };

  # undmg can't read the DMG's LZMA compression.
  nativeBuildInputs = [ _7zz ];
  unpackPhase = ''
    runHook preUnpack
    7zz x -snld "$src" >/dev/null
    runHook postUnpack
  '';
  sourceRoot = ".";

  dontConfigure = true;
  dontBuild = true;
  # Any change to the files breaks the code signature.
  dontFixup = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/Applications
    cp -a "$(find . -maxdepth 2 -name Rex.app -type d)" $out/Applications/
    runHook postInstall
  '';

  meta = {
    description = "Rex terminal multiplexer, macOS app";
    homepage = "https://www.superlogical.com/rex";
    license = lib.licenses.unfree;
    platforms = [ "aarch64-darwin" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
})
