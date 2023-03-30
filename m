From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_firefox-unwrapped:_disable_lto,_crashreporter_a?= =?utf-8?q?nd_webrtc_support_on_R=E2=80=A6?=
Date: Thu, 30 Mar 2023 17:35:41 +0000
Message-ID: <223921.c1490678013@nixpkgs.nixlore.dev>
In-Reply-To: <223921@nixpkgs.nixlore.dev>
References: <223921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223921#issuecomment-1490678013
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /nix/store/zj6fxxg70gw720nxjkazx6dkr6jgb32z-firefox-unwrapped-riscv64-unknown-linux-gnu-111.0.1

Can confirm this builds. Thanks!

I can imagine why LTO/PGO aren't working. Can you say what breaks with WebRTC and the crashreporter?
