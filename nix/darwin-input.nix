{ nixpkgsRelease, darwinVersion }:
let
  compatible =
    if darwinVersion.isReleaseBranch then
      nixpkgsRelease == darwinVersion.release
    else
      builtins.compareVersions nixpkgsRelease darwinVersion.release >= 0;
in
if compatible then ""
# 次期 release branch が未作成でも、unstable に対応する master は利用できる。
else if darwinVersion.isReleaseBranch && builtins.compareVersions nixpkgsRelease darwinVersion.release > 0 then
  "github:LnL7/nix-darwin"
else
  "github:LnL7/nix-darwin/nix-darwin-${nixpkgsRelease}"
