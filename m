From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unpin protobuf3_8 in multiple places
Date: Mon, 03 Oct 2022 13:54:08 +0000
Message-ID: <193416.c1265478761@nixpkgs.nixlore.dev>
In-Reply-To: <193416@nixpkgs.nixlore.dev>
References: <193416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193416#issuecomment-1265478761
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 193416` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.elegy
- python39Packages.elegy
- rippled
- rippled-validator-keys-tool

  12 packages built:

- emacsPackages.ac-mozc
- emacsPackages.mozc
- emacsPackages.mozc-cand-posframe
- emacsPackages.mozc-im
- emacsPackages.mozc-popup
- emacsPackages.mozc-temp
- ibus-engines.mozc
- python310Packages.coqui-trainer
- python310Packages.tensorboardx
- python39Packages.coqui-trainer
- python39Packages.tensorboardx
- tts

Failures are on target branch.
