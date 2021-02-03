From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rt{audio,midi}: refactor
Date: Wed, 03 Feb 2021 09:21:58 +0000
Message-ID: <111621.c772361021@nixpkgs.nixlore.dev>
In-Reply-To: <111621@nixpkgs.nixlore.dev>
References: <111621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111621#issuecomment-772361021
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 111621` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- giada

  3 packages failed to build:

- polyphone
- sdrangel
- vcv-rack

  16 packages built:

- csound-qt
- cubicsdr
- gqrx
- gr-ais
- gr-gsm
- gr-osmosdr
- pianobooster
- python37Packages.soapysdr-with-plugins
- python38Packages.soapysdr-with-plugins
- python39Packages.soapysdr-with-plugins
- qradiolink
- rtaudio
- rtl_433
- rtmidi
- soapyaudio
- soapysdr-with-plugins

(build failures all replicable on master)
