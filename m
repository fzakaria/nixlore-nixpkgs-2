From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less: 608 -> 633
Date: Wed, 24 May 2023 11:59:34 +0000
Message-ID: <233768.c1560987840@nixpkgs.nixlore.dev>
In-Reply-To: <233768@nixpkgs.nixlore.dev>
References: <233768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233768#issuecomment-1560987840
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 233768` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  20 packages marked as broken and skipped:

- electron-fiddle
- herwig
- liquidsoap
- powershell
- python310Packages.cnvkit
- python310Packages.cnvkit.dist
- python310Packages.nbdev
- python310Packages.nbdev.dist
- python311Packages.cnvkit
- python311Packages.cnvkit.dist
- python311Packages.nbdev
- python311Packages.nbdev.dist
- sherpa
- spark
- spark3
- spark_3_2
- spark_3_3
- spark_3_4
- vscode-fhs
- vscodium-fhs

  1 package blacklisted:

- darwin.builder

  7 packages failed to build:

- gawkextlib.haru
- haskellPackages.H
- haskellPackages.H.doc
- haskellPackages.ihaskell-inline-r
- haskellPackages.ihaskell-inline-r.doc
- haskellPackages.inline-r
- haskellPackages.inline-r.doc

  88 packages built:

- R
- awscli
- awscli.dist
- awscli2
- awscli2.dist
- bat
- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.prettybat
- circumflex
- colorless
- fzf-git-sh
- gawkextlib.abort
- gawkextlib.aregex
- gawkextlib.csv
- gawkextlib.errno
- gawkextlib.gawkextlib
- gawkextlib.gd
- gawkextlib.json
- gawkextlib.lmdb
- gawkextlib.mbs
- gawkextlib.mpfr
- gawkextlib.nl_langinfo
- gawkextlib.pgsql
- gawkextlib.redis
- gawkextlib.timex
- gawkextlib.xml
- git-recent
- git-remote-codecommit
- git-remote-codecommit.dist
- gitRepo (git-repo)
- home-manager
- iceshelf
- jira-cli-go
- less
- monotone
- nethack
- nethack-qt
- nimbo
- nimbo.dist
- patroni
- patroni.dist
- perl534Packages.AppSqitch
- perl534Packages.AppSqitch.devdoc
- perl534Packages.IOPager
- perl534Packages.IOPager.devdoc
- perl536Packages.AppSqitch
- perl536Packages.AppSqitch.devdoc
- perl536Packages.IOPager
- perl536Packages.IOPager.devdoc
- postgresql11JitPackages.plr
- postgresql11Packages.plr
- postgresql12JitPackages.plr
- postgresql12Packages.plr
- postgresql13JitPackages.plr
- postgresql13Packages.plr
- postgresqlJitPackages.plr (postgresql14JitPackages.plr)
- postgresqlPackages.plr (postgresql14Packages.plr)
- postgresql15JitPackages.plr
- postgresql15Packages.plr
- python310Packages.radian
- python310Packages.radian.dist
- python310Packages.rchitect
- python310Packages.rchitect.dist
- rivet (python310Packages.rivet)
- python310Packages.rpy2
- python310Packages.rpy2.dist
- ydiff (python310Packages.ydiff)
- ydiff.dist (python310Packages.ydiff.dist)
- python311Packages.radian
- python311Packages.radian.dist
- python311Packages.rchitect
- python311Packages.rchitect.dist
- python311Packages.rivet
- python311Packages.rpy2
- python311Packages.rpy2.dist
- python311Packages.ydiff
- python311Packages.ydiff.dist
- ranger
- ranger.dist
- sqitchMysql
- sqitchPg
- tests.pkg-config.defaultPkgConfigPackages.libR
- thepeg
- unison-ucm
