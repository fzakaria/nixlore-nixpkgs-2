From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-22.11] storcli: 7.2106.00 -> 7.2309.00, perccli: 7.1910.00 -> 7.2110.00
Date: Sun, 04 Dec 2022 19:50:33 +0000
Message-ID: <204511.r1203699778@nixpkgs.nixlore.dev>
In-Reply-To: <204511@nixpkgs.nixlore.dev>
References: <204511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204511#pullrequestreview-1203699778
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Packages are identical to those in `master` (same /nix/store path). Running `{storcli,percli} show` as in the original PR produces the same result.

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
