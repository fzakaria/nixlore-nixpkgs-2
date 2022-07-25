From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: enable stripping for cross-compilers
Date: Mon, 25 Jul 2022 09:25:19 +0000
Message-ID: <182513.c1193803630@nixpkgs.nixlore.dev>
In-Reply-To: <182513@nixpkgs.nixlore.dev>
References: <182513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182513#issuecomment-1193803630
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on `gcc`, `pkgsCross.mingw32.stdenv.cc`, `pkgsCross.powernv.stdenv.cc`. Ready for review.
UPDATE: also tested `pkgsLLVM`, `pkgsStatic`, `pkgsMusl`.
