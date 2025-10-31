{ pkgs ? import <nixpkgs> {} }:

(pkgs.buildFHSEnv {
  name = "jellyfin-tui";
  targetPkgs = pkgs: with pkgs; [
    go
    mpv
    yt-dlp
  ];
  profile = ''
    export GO111MODULE=on
  '';
}).env
