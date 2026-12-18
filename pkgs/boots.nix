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
    rev = "164d12e87ae5f3b181e8bbad9efe7469546ea5c2";
    leaveDotGit = true; # The gitignore files are required for the tests to pass.
    hash = "sha256-F7zMzehu4l3+JDdVnn4BPScpMbkPnom4HtMX6ujIHL4=";
  };

  cargoHash = "sha256-SS2vS6wAIF6e0LfkDcnygDGlJ0QXkNpPtDTB8Bykol0=";
})
