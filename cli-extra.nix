# Heavy packages and services that may not be wanted

{ pkgs, ... }:

{
  home.packages = with pkgs; [
    (agda.withPackages (p: [
      p.standard-library
    ]))
    android-tools
    boots
    cabal-install
    compiledb # to generate compile_commands.json for non-clang C projects
    clang-tools
    ffmpeg
    ghc
    haskell-language-server
    nix-output-monitor
    nixd
    pandoc
    python3
    sage
    scala
    steam-run-free # Fixes most library problems when running outside of Nix
    # https://wiki.nixos.org/wiki/TexLive#Combine_Sets
    (texliveMedium.withPackages (
      p: with p; [
        dvisvgm
        dvipng
        wrapfig
        amsmath
        ulem
        hyperref
        capt-of
        xcolor
        mylatexformat
        preview
        esint
        sectsty
        printlen
      ]
    ))
    yt-dlp
  ];

  services.syncthing.enable = true;

  home.file.".haskeline".text = "editMode: Vi";
  home.file.".ghci".source = dotfiles/ghci;
}
