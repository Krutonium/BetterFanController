{ lib, buildDotnetModule, dotnetCorePackages }:

buildDotnetModule rec {
  pname = "BetterFanController";
  version = "0.1";

  src = ./.;

  projectFile = "./BetterFanController.sln";
  nugetDeps = ./deps.json;
  dotnet-sdk = dotnetCorePackages.sdk_10_0;
  dotnet-runtime = dotnetCorePackages.runtime_10_0;
  executables = [ "BetterFanController" ];
}
