From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapysdr: fix CMAKE_INSTALL_LIBDIR for runtime module loading
Date: Thu, 08 Jul 2021 02:45:54 +0000
Message-ID: <129576.c876077641@nixpkgs.nixlore.dev>
In-Reply-To: <129576@nixpkgs.nixlore.dev>
References: <129576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129576#issuecomment-876077641
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129576` at a09d4566 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.osmosdr

  5 packages skipped due to time constraints:

- gnss-sdr
- gnuradioMinimal
- gqrx
- pothos
- sdrangel

  23 packages built successfully:

- cubicsdr
- gnuradio
- gnuradio3_8Packages.ais
- gnuradio3_8Packages.limesdr
- gnuradio3_8Packages.osmosdr
- gnuradioPackages.gnuradio
- limesuite
- python38Packages.soapysdr
- python38Packages.soapysdr-with-plugins
- python39Packages.soapysdr
- python39Packages.soapysdr-with-plugins
- qradiolink
- rtl_433
- soapyairspy
- soapyaudio
- soapybladerf
- soapyhackrf
- soapyremote
- soapyrtlsdr
- soapysdr
- soapysdr-with-plugins
- soapyuhd
- urh

--------

Result of `nixpkgs-review pr 129576` at a09d4566 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.osmosdr

  6 packages skipped due to time constraints:

- cubicsdr
- gnss-sdr
- gnuradioMinimal
- gqrx
- pothos
- sdrangel

  24 packages built successfully:

- gnuradio
- gnuradio3_8Packages.ais
- gnuradio3_8Packages.limesdr
- gnuradio3_8Packages.osmosdr
- gnuradioPackages.gnuradio
- limesuite
- python38Packages.soapysdr
- python38Packages.soapysdr-with-plugins
- python39Packages.soapysdr
- python39Packages.soapysdr-with-plugins
- qradiolink
- rtl_433
- soapyairspy
- soapyaudio
- soapybladerf
- soapyhackrf
- soapyremote
- soapyrtlsdr
- soapysdr
- soapysdr-with-plugins
- soapysdrplay
- soapyuhd
- urh
- welle-io
