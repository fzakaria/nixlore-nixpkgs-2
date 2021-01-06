From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbladeRF: unbreak the build
Date: Wed, 06 Jan 2021 19:38:29 +0000
Message-ID: <108595.c755575651@nixpkgs.nixlore.dev>
In-Reply-To: <108595@nixpkgs.nixlore.dev>
References: <108595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108595#issuecomment-755575651
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108595` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- gr-ais
- gr-gsm
- gr-osmosdr
- qradiolink

  12 packages built:

- cubicsdr
- dump1090
- gqrx
- libbladeRF
- python37Packages.soapysdr-with-plugins
- python38Packages.soapysdr-with-plugins
- python39Packages.soapysdr-with-plugins
- rtl_433
- sdrangel
- soapybladerf
- soapysdr-with-plugins
- welle-io
