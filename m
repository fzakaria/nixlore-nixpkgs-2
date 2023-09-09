From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312: 3.12.0b4 -> 3.12.0rc2; python38: 3.8.17 -> 3.7.18; python39: 3.9.17 -> 3.9.18
Date: Sat, 09 Sep 2023 23:32:20 +0000
Message-ID: <254221.c1712661974@nixpkgs.nixlore.dev>
In-Reply-To: <254221@nixpkgs.nixlore.dev>
References: <254221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254221#issuecomment-1712661974
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 254221` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- cjdns
- ntfy
- ntfy.dist

  8 packages failed to build:

- easyabc
- friture
- friture.dist
- google-cloud-sdk-gce
- klipper-firmware
- klipper-flash
- transifex-client
- transifex-client.dist

  31 packages built:

- blackmagic
- crossfire-server
- edgetx
- gcc-arm-embedded
- gcc-arm-embedded-11
- google-compute-engine
- google-compute-engine.dist
- libsForQt5.kdev-python
- monoid
- opentx
- osmscout-server
- proxmark3
- python312
- python312.debug
- python38
- python38.debug
- python38Full
- python38Full.debug
- python39
- python39.debug
- python39Full
- python39Full.debug
- qmk
- qmk.dist
- spidermonkey_78
- spidermonkey_78.dev
- taler-exchange
- taler-merchant
- valhalla
- zeroad
- zeroadPackages.zeroad-unwrapped

There is no regression on aarch64-linux.
