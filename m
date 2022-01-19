From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] (r)discount: use deterministic mangling
Date: Wed, 19 Jan 2022 08:57:19 +0000
Message-ID: <155492.c1016218479@nixpkgs.nixlore.dev>
In-Reply-To: <155492@nixpkgs.nixlore.dev>
References: <155492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155492#issuecomment-1016218479
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 155492` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt512.okular
- libsForQt514.discover
- libsForQt514.okular

  12 packages failed to build:

- blightmud-tts
- calligra
- chromium
- ddar
- fast-cli
- puppeteer-cli
- python310Packages.gruut
- python310Packages.phonemizer
- reveal-md
- sharedown
- ungoogled-chromium
- vulnix

  77 packages built:

- actionlint
- alttab
- arcan.all-wrapped
- arcan.arcan
- arcan.arcan-wrapped
- arcan.durden-wrapped
- espeak (arcan.espeak ,espeak-ng)
- arcan.pipeworld-wrapped
- arcan.prio-wrapped
- arcan.xarcan
- astroid
- atinout
- automirror
- blogc
- bundix
- bupstash
- cabal2nix
- cached-nix-shell
- cargo-update
- castget
- cpcfs
- crate2nix
- crystal2nix
- dasher
- dep2nix
- direwolf
- discount
- ejabberd
- ejson
- flock
- geteltorito
- git-lfs
- github-backup
- go2nix
- google-chrome
- google-chrome-beta
- google-chrome-dev
- gruut (python39Packages.gruut)
- gruut-ipa (python39Packages.gruut-ipa)
- haskellPackages.cabal2nix-unstable
- haskellPackages.discount
- haskellPackages.nvfetcher
- haskellPackages.update-nix-fetchgit
- httplz
- ipcalc
- jsduck
- kile
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- libsForQt5.okular (libsForQt515.okular ,plasma5Packages.okular)
- linux-router
- linux-router-without-wifi
- minder
- mob
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update-source
- notes-up (pantheon.notes-up)
- nvfetcher
- ocserv
- openwebrx
- orca
- pantheon.elementary-session-settings
- pdfpc
- prefetch-yarn-deps
- python310Packages.gruut-ipa
- python39Packages.phonemizer
- ronn
- roundup
- sparkleshare
- speechd
- sycl-info
- thiefmd
- tts
- update-nix-fetchgit
- vgo2nix
- yarn2nix
- zerotierone
