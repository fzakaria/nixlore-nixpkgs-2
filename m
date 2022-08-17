From: "tars0x9752" <tars0x9752@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blesh: unstable-2022-07-24 -> unstable-2022-07-29, refactor
Date: Wed, 17 Aug 2022 13:22:38 +0000
Message-ID: <185866.c1218004459@nixpkgs.nixlore.dev>
In-Reply-To: <185866@nixpkgs.nixlore.dev>
References: <185866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185866#issuecomment-1218004459
X-GitHub-Login: tars0x9752
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aiotter 
Hi, Could I have a review? (I'm not trying to rush, just wanted to send you a notice in case you haven't noticed yet.)

As a side note, I found that the current `ble.sh` has a small problem with the `nix develop` command and I made a patch for it. I'll include it in this PR if it's ok. So let me know if you'd like me to do so. More details: https://discourse.nixos.org/t/nix-print-dev-env-command-shows-some-assinments-to-readonly-variables/20916
