From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbedtls: 2.16.9 -> 2.26.0
Date: Mon, 19 Apr 2021 00:48:25 +0000
Message-ID: <119838.c822100111@nixpkgs.nixlore.dev>
In-Reply-To: <119838@nixpkgs.nixlore.dev>
References: <119838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119838#issuecomment-822100111
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119838` at ac271763 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- belle-sip
- haxe_3_2
- haxe_3_4
- liblinphone
- lime
- linphone
- obs-ndi

  22 packages built successfully:

- bctoolbox
- belcard
- belr
- bzrtp
- dislocker
- gauche
- gaucheBootstrap
- haxe (haxe_4_2)
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- hiawatha
- mbedtls
- mediastreamer
- mediastreamer-openh264
- msilbc
- neko
- ortp
- privoxy
- shadowsocks-libev
- trx

--------

Result of `nixpkgs-review pr 119838` at ac271763 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- obs-ndi <https://gist.github.com/f493e3c694418cae12ba663bad370772>

  1 package skipped due to time constraints:

- dolphinEmuMaster

  38 packages built successfully:

- bctoolbox
- belcard
- belle-sip
- belr
- bzrtp
- dislocker
- dolphinEmu
- gauche
- gaucheBootstrap
- haxe (haxe_4_2)
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_3_2
- haxe_3_4
- hiawatha
- liblinphone
- lime
- linphone
- lutris
- lutris-free
- mbedtls
- mediastreamer
- mediastreamer-openh264
- msilbc
- neko
- obs-gstreamer
- obs-move-transition
- obs-multi-rtmp
- obs-studio
- obs-v4l2sink
- obs-wlrobs
- ortp
- privoxy
- shadowsocks-libev
- trx
- yojimbo

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
