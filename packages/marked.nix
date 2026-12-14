{
  buildNpmPackage,
  fetchFromGitHub,
}:
buildNpmPackage (final: {
  pname = "marked";
  version = "18.0.5";

  src = fetchFromGitHub {
    owner = "markedjs";
    repo = "marked";
    tag = "v${final.version}";
    hash = "sha256-G6L2KqFzkpW5w520MfD4azSHUkbGPEpJ8LAPol/l8PM=";
  };

  npmDepsHash = "sha256-FFaRSmxWck5IxV7VXV+Qzty+Vvrz3hsr1Mb03DuNEpM=";
  meta.mainProgram = "marked";
})
