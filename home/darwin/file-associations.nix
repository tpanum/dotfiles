{ lib, pkgs, ... }:
let
  # Default apps by UTI ("all" = viewer and editor roles). macOS keeps these in
  # LaunchServices, so they are set with duti on every switch.
  associations = {
    "public.heic" = "com.apple.Preview";
    "public.heif" = "com.apple.Preview";
  };
in
{
  home.activation.fileAssociations = lib.hm.dag.entryAfter [ "writeBoundary" ] (
    lib.concatStringsSep "\n" (
      lib.mapAttrsToList (uti: app: "run ${pkgs.duti}/bin/duti -s ${app} ${uti} all") associations
    )
  );
}
