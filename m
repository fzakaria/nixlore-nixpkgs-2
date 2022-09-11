From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] treewide: pin failing packages to openssl_1_1
Date: Sun, 11 Sep 2022 20:11:08 +0000
Message-ID: <190667.c1243034279@nixpkgs.nixlore.dev>
In-Reply-To: <190667@nixpkgs.nixlore.dev>
References: <190667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190667#issuecomment-1243034279
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 190667` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- spark2
- spark_2_4

  3 packages failed to build:

- cargo-raze
- mrustc-bootstrap
- tremor-rs

  53 packages built:

- archiveopteryx
- bip
- break-time
- cargo-bisect-rustc
- cargo-dephell
- cfdyndns
- chit
- cliscord
- coinlive
- devserver
- eidolon
- espanso
- finalfrontier
- git-series
- gmnisrv
- habitat
- hadoop (hadoop3 ,hadoop_3_3)
- hash_extender
- hydra-cli
- imag
- journaldriver
- kore
- mdbook-plantuml
- movine
- ndn-cxx
- ndn-tools
- netease-music-tui
- nfd
- paperoni
- perl534Packages.ZonemasterCLI
- perl534Packages.ZonemasterEngine
- perl534Packages.ZonemasterLDNS
- zonemaster-cli (perl536Packages.ZonemasterCLI)
- perl536Packages.ZonemasterEngine
- perl536Packages.ZonemasterLDNS
- pig
- python310Packages.dask-yarn
- python310Packages.skein
- python39Packages.dask-yarn
- python39Packages.skein
- quill
- rucredstash
- shticker-book-unwritten
- spark (spark3 ,spark_3_2)
- spark_3_1
- spotify-tui
- sslsplit
- synapse-bt
- taizen
- tensorman
- tunnelto
- wkhtmltopdf-bin
- xbps
