# bebra-pkgs

Personal Nix package set, consumed as a flake input.

```nix
inputs.bebra-pkgs = {
  url = "github:Bebra-1337/bebra-pkgs";
  inputs.nixpkgs.follows = "nixpkgs";
};
```

Install a package directly:

```nix
home.packages = [ inputs.bebra-pkgs.packages.x86_64-linux.bettersoundcloud ];
```

or via the overlay (`pkgs.bettersoundcloud`):

```nix
nixpkgs.overlays = [ inputs.bebra-pkgs.overlays.default ];
```

Packages are bumped by `.github/workflows/bump.yml` (daily, `nix-update`). On the
consumer side `nix flake update bebra-pkgs` moves to the new commit.
