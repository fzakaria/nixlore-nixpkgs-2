From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_[staging]_binutils:_2.35.1_=E2=86=92_2.35.2?=
Date: Sun, 17 Oct 2021 20:24:52 +0000
Message-ID: <142012.c945189264@nixpkgs.nixlore.dev>
In-Reply-To: <142012@nixpkgs.nixlore.dev>
References: <142012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142012#issuecomment-945189264
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the patch for CVE-2021-3487 applies cleanly, so maybe we can address all four CVEs here?

https://sourceware.org/git/?p=binutils-gdb.git;a=commitdiff_plain;h=647cebce12a6b0a26960220caff96ff38978cf24;hp=239ca5e497dda2c151009d664d500086a5c2173a
