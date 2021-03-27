From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.pygments: add patch for CVE-2021-27291
Date: Sat, 27 Mar 2021 19:42:40 +0000
Message-ID: <117826.c808792454@nixpkgs.nixlore.dev>
In-Reply-To: <117826@nixpkgs.nixlore.dev>
References: <117826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117826#issuecomment-808792454
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117826` at 306c4657 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- couchdb
- mailpile

  1 package failed to build:

- opae <https://gist.github.com/d71f63ee1b87eafac5f143a4bf3a5720>

  14 packages skipped due to time constraints:

- fmbt
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- hplipWithPlugin_3_18_5
- ...

  28 packages built successfully:

- blastem
- cloudmonkey
- csound-manual
- curaByDagoma
- cura_stable
- ddar
- displaycal
- dockbarx
- global
- grass
- hplipWithPlugin_3_16_11
- hplip_3_16_11
- impressive
- loxodo
- metamorphose2
- nixops
- ocropus
- pdfread
- plover.stable
- rainbowstream
- roundup
- scyther
- shocco
- torchat
- trac
- tsung
- winpdb
- xfce.xfce4-dockbarx-plugin (xfce.xfce4_dockbarx_plugin)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117826` at 306c4657 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- blastem
- couchdb
- mailpile

  17 packages skipped due to time constraints:

- fmbt
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- grass
- ...

  21 packages built successfully:

- cloudmonkey
- csound-manual
- cura_stable
- ddar
- displaycal
- dockbarx
- global
- hplipWithPlugin_3_16_11
- hplip_3_16_11
- impressive
- loxodo
- metamorphose2
- nixops
- plover.stable
- rainbowstream
- roundup
- shocco
- torchat
- trac
- winpdb
- xfce.xfce4-dockbarx-plugin (xfce.xfce4_dockbarx_plugin)
