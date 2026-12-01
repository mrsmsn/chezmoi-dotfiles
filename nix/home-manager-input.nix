{ nixpkgsRelease, homeManagerVersion }:
if nixpkgsRelease == homeManagerVersion.release then ""
# 次期 release branch が未作成でも、unstable に対応する master は利用できる。
else if homeManagerVersion.isReleaseBranch && builtins.compareVersions nixpkgsRelease homeManagerVersion.release > 0 then
  "github:nix-community/home-manager"
else
  "github:nix-community/home-manager/release-${nixpkgsRelease}"
