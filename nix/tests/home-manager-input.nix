let
  select = import ../home-manager-input.nix;
  cases = {
    masterAheadOfPinnedNixpkgs = {
      nixpkgsRelease = "26.11";
      homeManagerVersion = { release = "27.05"; isReleaseBranch = false; };
      expected = "github:nix-community/home-manager/release-26.11";
    };
    matchingMaster = {
      nixpkgsRelease = "27.05";
      homeManagerVersion = { release = "27.05"; isReleaseBranch = false; };
      expected = "";
    };
    nixpkgsAheadOfMaster = {
      nixpkgsRelease = "27.05";
      homeManagerVersion = { release = "26.11"; isReleaseBranch = false; };
      expected = "github:nix-community/home-manager/release-27.05";
    };
    matchingReleaseBranch = {
      nixpkgsRelease = "26.11";
      homeManagerVersion = { release = "26.11"; isReleaseBranch = true; };
      expected = "";
    };
    outdatedReleaseBranch = {
      nixpkgsRelease = "27.05";
      homeManagerVersion = { release = "26.11"; isReleaseBranch = true; };
      expected = "github:nix-community/home-manager";
    };
    newerReleaseBranch = {
      nixpkgsRelease = "26.11";
      homeManagerVersion = { release = "27.05"; isReleaseBranch = true; };
      expected = "github:nix-community/home-manager/release-26.11";
    };
  };
in
builtins.mapAttrs (name: case:
  assert builtins.addErrorContext name (
    select (builtins.removeAttrs case [ "expected" ]) == case.expected
  );
  true
) cases
