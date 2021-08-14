From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.ExtUtilsMakeMaker: 7.56 -> 7.62
Date: Sat, 14 Aug 2021 12:00:28 +0000
Message-ID: <133767.c898885254@nixpkgs.nixlore.dev>
In-Reply-To: <133767@nixpkgs.nixlore.dev>
References: <133767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133767#issuecomment-898885254
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133767` at 1f426291 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.osmosdr

  1 package failed to build:

- direwolf <https://gist.github.com/96cfd289df9765a55f3cff8c6e2d9dfd>

  4 packages skipped due to time constraints:

- gnss-sdr
- pothos
- sdrangel
- trafficserver

  23 packages built successfully:

- cqrlog
- cubicsdr
- fldigi
- gnuradio3_8Packages.ais
- gnuradio3_8Packages.osmosdr
- gpredict
- gqrx
- hamlib (hamlib_3)
- hamlib_4
- klog
- perl532Packages.ExtUtilsCommand (perl532Packages.ExtUtilsMakeMaker)
- perl534Packages.ExtUtilsCommand (perl534Packages.ExtUtilsMakeMaker)
- python38Packages.soapysdr-with-plugins
- python39Packages.soapysdr-with-plugins
- qradiolink
- qsstv
- rtl_433
- slic3r
- soapyaudio
- soapysdr-with-plugins
- tlf
- welle-io
- xlog

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
