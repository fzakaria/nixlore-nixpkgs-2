From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: add version 1.76
Date: Thu, 22 Apr 2021 09:04:39 +0000
Message-ID: <120132.c824671838@nixpkgs.nixlore.dev>
In-Reply-To: <120132@nixpkgs.nixlore.dev>
References: <120132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120132#issuecomment-824671838
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 120132` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.osmosdr

  2 packages failed to build and already failed to build on hydra master:

- rippled: log was empty
- rippled-validator-keys-tool: log was empty

  25 packages failed to build and are new build failures:

- cubicsdr: log was empty
- gnss-sdr: log was empty
- gnuradio: log was empty
- gnuradio3_8: log was empty
- gnuradio3_8Minimal: log was empty
- gnuradio3_8Packages.gnuradio: log was empty
- gnuradio3_8Packages.limesdr: log was empty
- gnuradio3_8Packages.osmosdr: log was empty
- gnuradio3_8Packages.rds: log was empty
- gnuradioMinimal: log was empty
- gnuradioPackages.gnuradio: log was empty
- gqrx: log was empty
- inspectrum: log was empty
- monero: log was empty
- monero-gui: log was empty
- pothos: log was empty
- python38Packages.soapysdr-with-plugins: log was empty
- python39Packages.soapysdr-with-plugins: log was empty
- qradiolink: log was empty
- rtl_433: log was empty
- sdrangel: log was empty
- soapysdr-with-plugins: log was empty
- soapyuhd: log was empty
- uhd: log was empty
- welle-io: log was empty

8 packages built:

- boost176 (boost17x)
- colmap
- colmapWithCuda
- ifcopenshell (python38Packages.ifcopenshell)
- mtxclient
- nheko
- python39Packages.ifcopenshell
- qmediathekview
