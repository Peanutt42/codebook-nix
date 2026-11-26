{
  description = "Reusable Nix helpers for offline Codebook spell checking";

  outputs = { self }: {
    lib = rec {
      mkCodebookDictionaries =
        { pkgs }:
        let
          files = [
            {
              url = "https://raw.githubusercontent.com/streetsidesoftware/cspell-dicts/refs/heads/main/dictionaries/dart/dict/dart.txt";
              dstFile = "808c6127070351569c60eebf73f9222a1a844f17b3b123979a881540d5683379";
              contentHash = "ec7c2f2928ae392a13146bfb609d9e9a67afb72909e0597de2681838520d67fb";
              nixHash = "sha256-7HwvKSiuOSoTFGv7YJ2emmevtykJ4Fl94mgYOFINZ/s=";
              lastChecked = "2026-11-26T09:07:12.074219577Z";
            }
            {
              url = "https://raw.githubusercontent.com/blopker/dictionaries/refs/heads/main/dictionaries/de/index.dic";
              dstFile = "c8f76b64987046af740de0598889a37a077e639ae02dcb1200719794a1bdbd26";
              contentHash = "b5c781a0cf6f285fb6b9b8ab02fbea104b987104a1efdda8a835837e89e3ec77";
              nixHash = "sha256-tceBoM9vKF+2ubirAvvqEEuYcQSh792oqDWDfonj7Hc=";
              lastChecked = "2026-11-26T09:07:12.212041905Z";
            }
            {
              url = "https://raw.githubusercontent.com/blopker/dictionaries/refs/heads/main/dictionaries/en-GB/index.dic";
              dstFile = "bc06630e4be598a428455aa6c9baf134664b9197a11103922353267197b500a9";
              contentHash = "869fe17ba4ee4b5401c60a666ee2d6a3dcc237f460b7294435df1cc6a799aa57";
              nixHash = "sha256-hp/he6TuS1QBxgpmbuLWo9zCN/RgtylENd8cxqeZqlc=";
              lastChecked = "2026-11-26T09:07:12.282293510Z";
            }
            {
              url = "https://raw.githubusercontent.com/streetsidesoftware/cspell-dicts/refs/heads/main/dictionaries/csharp/dict/csharp.txt";
              dstFile = "b3e4e7e3c9e42e8f17a15561557c5073025d0216eb91025857cd87dbe7bbdff4";
              contentHash = "b38f88d11f96925573f8f9da68db320394249fac7f9181491c69b57dfd869a95";
              nixHash = "sha256-s4+I0R+WklVz+PnaaNsyA5Qkn6x/kYFJHGm1ff2GmpU=";
              lastChecked = "2026-11-26T09:07:12.014934716Z";
            }
            {
              url = "https://raw.githubusercontent.com/blopker/dictionaries/refs/heads/main/dictionaries/de/index.aff";
              dstFile = "f224534c1fb2ff24c0693559429baae3c61355d28d7b3c12c46b43e3c0c645ff";
              contentHash = "57fdd1b16aac2131003c91e0cf2a488becb970382a402a9ce089307301cb3ef0";
              nixHash = "sha256-V/3RsWqsITEAPJHgzypIi+y5cDgqQCqc4IkwcwHLPvA=";
              lastChecked = "2026-11-26T09:07:12.211379630Z";
            }
            {
              url = "https://raw.githubusercontent.com/streetsidesoftware/cspell-dicts/refs/heads/main/dictionaries/en_US/src/hunspell/en_US-large.aff";
              dstFile = "950756a16032e8987be869a56deb8bcb41869f44f249b4142acca23adb78162c";
              contentHash = "c7a8c4d08c29d237880844b1623099f59092602f189be38ce3912e457ff38bc1";
              nixHash = "sha256-x6jE0Iwp0jeICESxYjCZ9ZCSYC8Ym+OM45EuRX/zi8E=";
              lastChecked = "2026-11-26T09:07:12.360307452Z";
            }
            {
              url = "https://raw.githubusercontent.com/streetsidesoftware/cspell-dicts/refs/heads/main/dictionaries/golang/dict/go.txt";
              dstFile = "f830dcdfce43b65bd426d80516365db3371b18c98d1415f2d6247d91222b84c8";
              contentHash = "24e033492ac6677643537c14cc9381b24f9d57e236c8238da46137333d207c7b";
              nixHash = "sha256-JOAzSSrGZ3ZDU3wUzJOBsk+dV+I2yCONpGE3Mz0gfHs=";
              lastChecked = "2026-11-26T09:07:12.393416155Z";
            }
            {
              url = "https://raw.githubusercontent.com/streetsidesoftware/cspell-dicts/refs/heads/main/dictionaries/terraform/dict/terraform.txt";
              dstFile = "35dbf7bd399bc19c9588d73b0cd16e152e5c1d9ea684f54eae4f75aa541473ae";
              contentHash = "a245c5d8e53949c1ccde749eeee77fbc9ddc96c720fd89f237bbd9ad72b221b1";
              nixHash = "sha256-okXF2OU5ScHM3nSe7ud/vJ3clscg/YnyN7vZrXKyIbE=";
              lastChecked = "2026-11-26T09:25:48.547500691Z";
            }
            {
              url = "https://raw.githubusercontent.com/streetsidesoftware/cspell-dicts/refs/heads/main/dictionaries/en_US/src/hunspell/en_US-large.dic";
              dstFile = "c73b2d3b489fe347073b42033732de277017816a981ef330ee00aba938ffb136";
              contentHash = "ae6a954150706152d111348160fccc3a2e5b34ecdb684fe9a6910938dd7b05cf";
              nixHash = "sha256-rmqVQVBwYVLRETSBYPzMOi5bNOzbaE/pppEJON17Bc8=";
              lastChecked = "2026-11-26T09:07:12.361582130Z";
            }
            {
              url = "https://raw.githubusercontent.com/streetsidesoftware/cspell-dicts/refs/heads/main/dictionaries/software-terms/dict/computing-acronyms.txt";
              dstFile = "052212b4da14088e16a7a1f79c7a120ece2c50c08bd816d3a19b148ed106aa65";
              contentHash = "3654d7893d7803ec3682c9ffa19a0bff092e4cb6d4caef7d41804c37e3baf18a";
              nixHash = "sha256-NlTXiT14A+w2gsn/oZoL/wkuTLbUyu99QYBMN+O68Yo=";
              lastChecked = "2026-11-26T09:07:11.977190132Z";
            }
            {
              url = "https://raw.githubusercontent.com/streetsidesoftware/cspell-dicts/refs/heads/main/dictionaries/rust/dict/rust.txt";
              dstFile = "fce343c7aab26f4f0085adfdbc03258ddf1a039c8cf69133e2055855702a0e3f";
              contentHash = "2e52162ad38c621456265b5021281e0588bdf85b610b9211349886e2cbf04e9a";
              nixHash = "sha256-LlIWKtOMYhRWJltQISgeBYi9+FthC5IRNJiG4svwTpo=";
              lastChecked = "2026-11-26T09:07:12.408060714Z";
            }
            {
              url = "https://raw.githubusercontent.com/blopker/dictionaries/refs/heads/main/dictionaries/en-GB/index.aff";
              dstFile = "4a784202c3ffa2b071ea573c9ce7d24fcde8cffe7f8419af73ddec4b8d390c63";
              contentHash = "8ae1f19d4840d957728ad90555d5a8dff6cc5c046279c95ff0c00fc0a0136c7b";
              nixHash = "sha256-iuHxnUhA2VdyitkFVdWo3/bMXARieclf8MAPwKATbHs=";
              lastChecked = "2026-11-26T09:07:12.281340525Z";
            }
            {
              url = "https://raw.githubusercontent.com/streetsidesoftware/cspell-dicts/refs/heads/main/dictionaries/software-terms/dict/softwareTerms.txt";
              dstFile = "0f9daa470a3e7ac6f9285c8eb0b6b9c9809fd045a8847b8bc30de7eae03c8438";
              contentHash = "8061b9f768a9b9ec70b0468431278aa7b0e30a65d024f39042f7b26295b71378";
              nixHash = "sha256-gGG592ipuexwsEaEMSeKp7DjCmXQJPOQQveyYpW3E3g=";
              lastChecked = "2026-11-26T09:07:12.422276974Z";
            }
          ];
          metadata = builtins.toJSON {
            files = builtins.listToAttrs (
              map (file: {
                name = file.url;
                value = {
                  path = "@out@/share/codebook/cache/${file.dstFile}";
                  last_checked = file.lastChecked;
                  last_modified = null;
                  content_hash = file.contentHash;
                };
              }) files
            );
          };
          metadataFile = pkgs.writeText "codebook-metadata.json" metadata;
          copyDictionary = file: ''
            cp ${
              pkgs.fetchurl {
                inherit (file) url;
                hash = file.nixHash;
              }
            } "$out/share/codebook/cache/${file.dstFile}"
          '';
        in
        pkgs.runCommand "codebook-dictionaries" { } ''
          mkdir -p "$out/share/codebook/cache"
          ${builtins.concatStringsSep "\n" (map copyDictionary files)}
          substitute ${metadataFile} \
            "$out/share/codebook/cache/_metadata.json" \
            --replace-fail '@out@' "$out"
        '';

      mkCodebookCheck =
        {
          pkgs,
          src,
          codebookPackage ? pkgs.codebook,
        }:
        let
          dictionaries = mkCodebookDictionaries { inherit pkgs; };
        in
        pkgs.runCommand "codebook-spellcheck"
          {
            nativeBuildInputs = [ codebookPackage ];
          }
          ''
            export HOME="$TMPDIR/home"
            export XDG_DATA_HOME="$TMPDIR/xdg-data"
            export NO_NETWORK=1
            mkdir -p "$XDG_DATA_HOME/codebook"
            ln -s "${dictionaries}/share/codebook/cache" "$XDG_DATA_HOME/codebook/cache"
            cd ${src}
            codebook-lsp lint .
            touch "$out"
          '';
    };
  };
}
