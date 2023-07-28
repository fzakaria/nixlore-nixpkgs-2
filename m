From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.18.16 -> 9.18.17
Date: Fri, 28 Jul 2023 21:21:10 +0000
Message-ID: <245921.c1656346671@nixpkgs.nixlore.dev>
In-Reply-To: <245921@nixpkgs.nixlore.dev>
References: <245921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245921#issuecomment-1656346671
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed `nix-review` failures, failed for `-ENOSPC`: `filesystem error: cannot rename: No space left on device [/nix/store/.tmp-link-1257869-2021760633] [/nix/store/h2xqpjphk3z3mqyvh4g0j5q0b1zlj2fy-tmpfiles.d/var.conf]`
