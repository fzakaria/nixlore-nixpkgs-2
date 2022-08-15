From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [22.05] monero-{cli,gui}: 0.17.3.2 -> 0.18.1.0
Date: Mon, 15 Aug 2022 13:21:48 +0000
Message-ID: <186792.c1215008659@nixpkgs.nixlore.dev>
In-Reply-To: <186792@nixpkgs.nixlore.dev>
References: <186792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186792#issuecomment-1215008659
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- flexoptix-app
- oxen

  38 packages built:

- blackmagic
- dolphin-emu-beta
- dolphin-emu-primehack
- flirc
- footswitch
- gen-oath-safe
- haven-cli
- headset-charge-indicator
- headsetcontrol
- hidapi
- hyperion-ng
- libretro.dolphin
- libu2f-host
- lutris
- lutris-free
- mixxx
- monado
- monero-cli
- monero-gui
- mspds
- nitrokey-app
- ocamlPackages.hidapi
- openhmd
- openocd
- openrgb
- python310Packages.hid
- python310Packages.usbrelay-py
- python39Packages.hid
- python39Packages.usbrelay-py
- qmk
- randomx
- retroarchFull
- tinygo
- usbrelay
- usbrelayd
- yubikey-manager
- yubikey-manager-qt
- yubioath-desktop

The two broken packages were already broken (one unfree).
