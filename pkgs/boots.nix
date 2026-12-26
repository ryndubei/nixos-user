{
  lib,
  rustPlatform,
  fetchFromGitea,
}:
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "boots";
  version = lib.substring 0 8 finalAttrs.src.rev;

  src = fetchFromGitea {
    domain = "codeberg.org";
    owner = "leana8959";
    repo = "boots";
    rev = "49e2c2319cdcd96d387793e85ba9a3115472afcc";
    leaveDotGit = true; # The gitignore files are required for the tests to pass.
    hash = "sha256-1d1ybzPNqSj9zQrUcLzQUAgKB/zDAxcv+FAxQfOlack=";
  };

  cargoHash = "sha256-x5FP/cwHi7oN4QxUi95OzMu+IO66r8Qq9xc0UfqpiWo=";
})
