let
  select = import ../darwin-input.nix;
  cases = {
    masterAheadOfPinnedNixpkgs = {
      nixpkgsRelease = "26.11";
      darwinVersion = { release = "27.05"; isReleaseBranch = false; };
      expected = "github:LnL7/nix-darwin/nix-darwin-26.11";
    };
    matchingMaster = {
      nixpkgsRelease = "27.05";
      darwinVersion = { release = "27.05"; isReleaseBranch = false; };
      expected = "";
    };
    nixpkgsAheadOfMaster = {
      nixpkgsRelease = "27.05";
      darwinVersion = { release = "26.11"; isReleaseBranch = false; };
      expected = "";
    };
    matchingReleaseBranch = {
      nixpkgsRelease = "26.11";
      darwinVersion = { release = "26.11"; isReleaseBranch = true; };
      expected = "";
    };
    outdatedReleaseBranch = {
      nixpkgsRelease = "27.05";
      darwinVersion = { release = "26.11"; isReleaseBranch = true; };
      expected = "github:LnL7/nix-darwin";
    };
    newerReleaseBranch = {
      nixpkgsRelease = "26.11";
      darwinVersion = { release = "27.05"; isReleaseBranch = true; };
      expected = "github:LnL7/nix-darwin/nix-darwin-26.11";
    };
  };
in
builtins.mapAttrs (name: case:
  assert builtins.addErrorContext name (
    select (builtins.removeAttrs case [ "expected" ]) == case.expected
  );
  true
) cases
