From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=F0=9F=A6=9D_NixOS_22.11_-_Feature_Freeze_&_Release_Blocker?= =?utf-8?q?s?=
Date: Mon, 03 Oct 2022 18:04:16 +0000
Message-ID: <194208.c1265831550@nixpkgs.nixlore.dev>
In-Reply-To: <194208@nixpkgs.nixlore.dev>
References: <194208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194208#issuecomment-1265831550
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a blocker per se (Mobile NixOS still expects unstable outright), but it would be nice to have the help to bring the almost complete Plasma Mobile PR in

  - https://github.com/NixOS/nixpkgs/pull/185191 (to fix AArch64 builds)
  - https://github.com/NixOS/nixpkgs/pull/193858
  - https://github.com/NixOS/nixpkgs/pull/196047

Main unsolved issue is that plasma phone dialer segfault, everything else has solutions written-up already. So reviewing
