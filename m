From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ccache:_4.4_=E2=86=92_4.4.1?=
Date: Mon, 13 Sep 2021 03:33:26 +0000
Message-ID: <137387.c917809863@nixpkgs.nixlore.dev>
In-Reply-To: <137387@nixpkgs.nixlore.dev>
References: <137387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137387#issuecomment-917809863
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I'm sandboxing as well. The issue reproduces on every commit I've tried since the 4.4 bump. Maybe a filesystem issue? My nix store is on zfs, that's the only atypical part of my setup I can think of.
