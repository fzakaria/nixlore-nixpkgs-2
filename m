From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] haskellPackages: update stackage and hackage
Date: Wed, 11 Aug 2021 03:32:25 +0000
Message-ID: <133422.c896472959@nixpkgs.nixlore.dev>
In-Reply-To: <133422@nixpkgs.nixlore.dev>
References: <133422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133422#issuecomment-896472959
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133422` at c84e14dc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- echidna

  6 packages failed to build:

- haskellPackages.composite-dhall <https://gist.github.com/d532e327c4d48848ae1dbfc103913cec>
- haskellPackages.hq <https://gist.github.com/8dd2671c94fe6a2e9969ad29b4b5438e>
- haskellPackages.jet-stream <https://gist.github.com/464c9a6cf52b80690e26d4b01cf09e6e>
- haskellPackages.lnurl <https://gist.github.com/ceb9045904bdde6b0cda65546efc82ca>
- haskellPackages.lnurl-authenticator <https://gist.github.com/2e0512daad6ca5641d13d2f9876e1c9e>
- haskellPackages.monomer <https://gist.github.com/bba96ce5dd7eb1d9b2f4e553ece3c211>

  3 packages skipped due to time constraints:

- haskellPackages.chatter
- haskellPackages.hgeometry
- haskellPackages.poker

  129 packages built successfully:

- haskell-language-server
- haskellPackages.Jikka
- haskellPackages.MonadRandom
- haskellPackages.MonadRandomLazy
- haskellPackages.Randometer
- haskellPackages.SimpleEA
- haskellPackages.abc-puzzle
- haskellPackages.acme-lolcat
- haskellPackages.ascii-cows
- haskellPackages.ascii-holidays
- haskellPackages.bearriver
- haskellPackages.bnb-staking-csvs
- haskellPackages.boltzmann-samplers
- haskellPackages.chakra
- haskellPackages.chassis
- haskellPackages.chessIO
- haskellPackages.cointracking-imports
- haskellPackages.compdoc
- haskellPackages.compdoc-dhall-decoder
- haskellPackages.composite-lens-extra
- haskellPackages.concurrent-sa
- haskellPackages.diagrams
- haskellPackages.diagrams-contrib
- haskellPackages.dice
- haskellPackages.diversity
- haskellPackages.draw-poker
- haskellPackages.dsv
- haskellPackages.dunai
- haskellPackages.dunai-test
- haskellPackages.essence-of-live-coding-quickcheck
- haskellPackages.fluffy
- haskellPackages.general-games
- haskellPackages.genvalidity-sydtest
- haskellPackages.genvalidity-sydtest-aeson
- haskellPackages.genvalidity-sydtest-hashable
- haskellPackages.genvalidity-sydtest-lens
- haskellPackages.genvalidity-sydtest-persistent
- haskellPackages.ghcide
- haskellPackages.haskell-language-server
- haskellPackages.haskseg
- haskellPackages.hgeometry-combinatorial
- haskellPackages.hls-brittany-plugin
- haskellPackages.hls-class-plugin
- haskellPackages.hls-eval-plugin
- haskellPackages.hls-explicit-imports-plugin
- haskellPackages.hls-floskell-plugin
- haskellPackages.hls-fourmolu-plugin
- haskellPackages.hls-haddock-comments-plugin
- haskellPackages.hls-hlint-plugin
- haskellPackages.hls-module-name-plugin
- haskellPackages.hls-ormolu-plugin
- haskellPackages.hls-pragmas-plugin
- haskellPackages.hls-refine-imports-plugin
- haskellPackages.hls-retrie-plugin
- haskellPackages.hls-splice-plugin
- haskellPackages.hls-stylish-haskell-plugin
- haskellPackages.hls-tactics-plugin
- haskellPackages.hls-test-utils
- haskellPackages.hmatrix-morpheus
- haskellPackages.hopfield-networks
- haskellPackages.hscharm
- haskellPackages.ihaskell-diagrams
- haskellPackages.interactive-plot
- haskellPackages.interp
- haskellPackages.java-poker
- haskellPackages.lambda-sampler
- haskellPackages.lambdabot
- haskellPackages.lambdabot-core
- haskellPackages.lambdabot-haskell-plugins
- haskellPackages.lambdabot-irc-plugins
- haskellPackages.lambdabot-misc-plugins
- haskellPackages.lambdabot-novelty-plugins
- haskellPackages.lambdabot-reference-plugins
- haskellPackages.lambdabot-social-plugins
- haskellPackages.learning-hmm
- haskellPackages.left4deadrl
- haskellPackages.mad-props
- haskellPackages.misfortune
- haskellPackages.monad-choice
- haskellPackages.monad-markov
- haskellPackages.mongoDB
- haskellPackages.morley-prelude
- haskellPackages.mpeff
- haskellPackages.mu-prometheus
- haskellPackages.overload
- haskellPackages.perfect-vector-shuffle
- haskellPackages.phonetic-languages-rhythmicity
- haskellPackages.phonetic-languages-simplified-examples-array
- haskellPackages.phonetic-languages-simplified-generalized-examples-array
- haskellPackages.phonetic-languages-simplified-generalized-properties-array
- haskellPackages.phonetic-languages-simplified-properties-array
- haskellPackages.pipes-bzip
- haskellPackages.pipes-mongodb
- haskellPackages.prometheus-client
- haskellPackages.prometheus-metrics-ghc
- haskellPackages.prometheus-proc
- haskellPackages.pure-shuffle
- haskellPackages.random-extras
- haskellPackages.random-fu
- haskellPackages.random-fu-multivariate
- haskellPackages.random-shuffle
- haskellPackages.random-tree
- haskellPackages.rank-product
- haskellPackages.retrie
- haskellPackages.rhine
- haskellPackages.rhine-gloss
- haskellPackages.roc-id
- haskellPackages.safe-coloured-text-gen
- haskellPackages.safe-coloured-text-layout
- haskellPackages.safe-coloured-text-layout-gen
- haskellPackages.shake-bench
- haskellPackages.simple-effects
- haskellPackages.simple-genetic-algorithm-mr
- haskellPackages.smarties
- haskellPackages.snowchecked
- haskellPackages.solana-staking-csvs
- haskellPackages.statistics-linreg
- haskellPackages.tak
- haskellPackages.tak-ai
- haskellPackages.token-limiter-concurrent
- haskellPackages.tophat
- haskellPackages.turni
- haskellPackages.useragents
- haskellPackages.vivid
- haskellPackages.wai-middleware-prometheus
- haskellPackages.wholepixels
- haskellPackages.yu-auth
- haskellPackages.yu-utils
- lambdabot

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/haskell-modules/generic-builder.nix:663:3:
```
    |
663 |   meta = { inherit homepage license platforms; }
    |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133422` at c84e14dc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- haskellPackages.composite-dhall <https://gist.github.com/4525fa240b2524e3e3e72d6559e5429f>
- haskellPackages.jet-stream <https://gist.github.com/72f0551a5c200334f0ad7143d005c2d8>
- haskellPackages.lnurl <https://gist.github.com/db2f5cbf1527936d5b90d5e2d9aa97a5>
- haskellPackages.lnurl-authenticator <https://gist.github.com/b82a359eb91d1cc745aa5e5397a43083>
- haskellPackages.monomer <https://gist.github.com/71d4fc2a1144fb0d09efe13eb481c233>

  4 packages skipped due to time constraints:

- haskellPackages.chatter
- haskellPackages.hgeometry
- haskellPackages.poker
- ihaskell

  134 packages built successfully:

- all-cabal-hashes
- echidna
- haskell-language-server
- haskellPackages.HQu
- haskellPackages.Jikka
- haskellPackages.MonadRandom
- haskellPackages.MonadRandomLazy
- haskellPackages.Randometer
- haskellPackages.SimpleEA
- haskellPackages.abc-puzzle
- haskellPackages.acme-lolcat
- haskellPackages.ascii-cows
- haskellPackages.ascii-holidays
- haskellPackages.bearriver
- haskellPackages.bnb-staking-csvs
- haskellPackages.boltzmann-samplers
- haskellPackages.chakra
- haskellPackages.chassis
- haskellPackages.chessIO
- haskellPackages.cointracking-imports
- haskellPackages.compdoc
- haskellPackages.compdoc-dhall-decoder
- haskellPackages.composite-lens-extra
- haskellPackages.concurrent-sa
- haskellPackages.diagrams
- haskellPackages.diagrams-contrib
- haskellPackages.dice
- haskellPackages.diversity
- haskellPackages.draw-poker
- haskellPackages.dsv
- haskellPackages.dunai
- haskellPackages.dunai-test
- haskellPackages.essence-of-live-coding-quickcheck
- haskellPackages.fluffy
- haskellPackages.general-games
- haskellPackages.genvalidity-sydtest
- haskellPackages.genvalidity-sydtest-aeson
- haskellPackages.genvalidity-sydtest-hashable
- haskellPackages.genvalidity-sydtest-lens
- haskellPackages.genvalidity-sydtest-persistent
- haskellPackages.ghcide
- haskellPackages.haskell-language-server
- haskellPackages.haskseg
- haskellPackages.hgeometry-combinatorial
- haskellPackages.hls-brittany-plugin
- haskellPackages.hls-class-plugin
- haskellPackages.hls-eval-plugin
- haskellPackages.hls-explicit-imports-plugin
- haskellPackages.hls-floskell-plugin
- haskellPackages.hls-fourmolu-plugin
- haskellPackages.hls-haddock-comments-plugin
- haskellPackages.hls-hlint-plugin
- haskellPackages.hls-module-name-plugin
- haskellPackages.hls-ormolu-plugin
- haskellPackages.hls-pragmas-plugin
- haskellPackages.hls-refine-imports-plugin
- haskellPackages.hls-retrie-plugin
- haskellPackages.hls-splice-plugin
- haskellPackages.hls-stylish-haskell-plugin
- haskellPackages.hls-tactics-plugin
- haskellPackages.hls-test-utils
- haskellPackages.hmatrix-morpheus
- haskellPackages.hopfield-networks
- haskellPackages.hq
- haskellPackages.hscharm
- haskellPackages.ihaskell-diagrams
- haskellPackages.interactive-plot
- haskellPackages.interp
- haskellPackages.java-poker
- haskellPackages.lambda-sampler
- haskellPackages.lambdabot
- haskellPackages.lambdabot-core
- haskellPackages.lambdabot-haskell-plugins
- haskellPackages.lambdabot-irc-plugins
- haskellPackages.lambdabot-misc-plugins
- haskellPackages.lambdabot-novelty-plugins
- haskellPackages.lambdabot-reference-plugins
- haskellPackages.lambdabot-social-plugins
- haskellPackages.learning-hmm
- haskellPackages.left4deadrl
- haskellPackages.mad-props
- haskellPackages.misfortune
- haskellPackages.monad-choice
- haskellPackages.monad-markov
- haskellPackages.mongoDB
- haskellPackages.morley-prelude
- haskellPackages.mpeff
- haskellPackages.mu-prometheus
- haskellPackages.overload
- haskellPackages.perfect-vector-shuffle
- haskellPackages.phonetic-languages-rhythmicity
- haskellPackages.phonetic-languages-simplified-examples-array
- haskellPackages.phonetic-languages-simplified-generalized-examples-array
- haskellPackages.phonetic-languages-simplified-generalized-properties-array
- haskellPackages.phonetic-languages-simplified-properties-array
- haskellPackages.pipes-bzip
- haskellPackages.pipes-mongodb
- haskellPackages.prometheus-client
- haskellPackages.prometheus-metrics-ghc
- haskellPackages.prometheus-proc
- haskellPackages.pure-shuffle
- haskellPackages.random-extras
- haskellPackages.random-fu
- haskellPackages.random-fu-multivariate
- haskellPackages.random-shuffle
- haskellPackages.random-tree
- haskellPackages.rank-product
- haskellPackages.retrie
- haskellPackages.rhine
- haskellPackages.rhine-gloss
- haskellPackages.roc-id
- haskellPackages.safe-coloured-text-gen
- haskellPackages.safe-coloured-text-layout
- haskellPackages.safe-coloured-text-layout-gen
- haskellPackages.shake-bench
- haskellPackages.simple-effects
- haskellPackages.simple-genetic-algorithm-mr
- haskellPackages.smarties
- haskellPackages.snowchecked
- haskellPackages.solana-staking-csvs
- haskellPackages.statistics-linreg
- haskellPackages.tak
- haskellPackages.tak-ai
- haskellPackages.token-limiter-concurrent
- haskellPackages.tophat
- haskellPackages.turni
- haskellPackages.useragents
- haskellPackages.vivid
- haskellPackages.wai-middleware-prometheus
- haskellPackages.wholepixels
- haskellPackages.yu-auth
- haskellPackages.yu-utils
- hyper-haskell
- lambdabot

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/haskell-modules/generic-builder.nix:663:3:
```
    |
663 |   meta = { inherit homepage license platforms; }
    |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
