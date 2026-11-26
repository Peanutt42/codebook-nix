# codebook-nix

Nix flake to be able to run <https://github.com/blopker/codebook> in a flake.nix in the checkPhase

Normal codebook-lsp needs network access to fetch dictionaries.

## Use from another flake

Add the input:

```nix
inputs.codebook-nix.url = "github:Peanutt42/codebook-nix";
```

Then, inside the per-system outputs where `pkgs` is defined:

```nix
checks.codebook = codebook-nix.lib.mkCodebookCheck {
  inherit pkgs;
  src = self;
};
```

`src` is the project source tree to lint. `codebookPackage` is optional and defaults to `pkgs.codebook`:

```nix
checks.codebook = codebook-nix.lib.mkCodebookCheck {
  inherit pkgs;
  src = self;
  codebookPackage = pkgs.codebook;
};
```

## Build only the cache

```nix
codebookDictionaries = codebook-nix.lib.mkCodebookDictionaries { inherit pkgs; };
```

The resulting output contains `share/codebook/cache/_metadata.json` and all dictionary cache files.

## Behavior

The check sets an isolated `HOME` and `XDG_DATA_HOME`, sets `NO_NETWORK=1`, links the prebuilt cache into Codebook's expected cache location, and runs `codebook-lsp lint .` against `src`.

## Updating dictionaries

The dictionary URLs, Nix fixed-output hashes (`nixHash`), Codebook content hashes (`contentHash`), cache filenames (`dstFile`), and `lastChecked` timestamps are pinned in `flake.nix`. Update these together when refreshing a dictionary.

