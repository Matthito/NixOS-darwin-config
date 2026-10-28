#files where every depencies must go
{ config, pkgs, lib, ... }:

let
  withPkgs = pkgList: with pkgs; pkgList;
in
{
  environment.systemPackages = with pkgs; [
    libjpeg
    zlib
    libtiff
    freetype
    lcms2
    libwebp
    openjpeg
    libimagequant
    libraqm
    libxcb
    libavif
    python312
  ];
}
#pillow (bunch of all depencies from libjpeg to python312)

