From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Thu, 25 Feb 2021 20:51:18 +0000
Message-ID: <106599.c786194858@nixpkgs.nixlore.dev>
In-Reply-To: <106599@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#issuecomment-786194858
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 106599` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.nixos-functions.nixos-test

  17 packages failed to build:

- gnss-sdr
- gnuradio3_7
- gnuradio3_7Minimal
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- gnuradioMinimal
- gnuradioPackages.limesdr
- gnuradioPackages.osmosdr
- gnuradioPackages.rds
- gqrx
- inspectrum
- qradiolink

  12 packages built:

- cubicsdr
- gnuradio
- gnuradioPackages.gnuradio
- python37Packages.soapysdr-with-plugins
- python38Packages.soapysdr-with-plugins
- python39Packages.soapysdr-with-plugins
- rtl_433
- sdrangel
- soapysdr-with-plugins
- soapyuhd
- uhd
- welle-io
