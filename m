From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spdlog: 1.11.0 -> 1.12.0
Date: Sat, 09 Sep 2023 21:52:20 +0000
Message-ID: <250435.c1712648516@nixpkgs.nixlore.dev>
In-Reply-To: <250435@nixpkgs.nixlore.dev>
References: <250435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250435#issuecomment-1712648516
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting.. I wonder why `or-tools` is not present in your nixpkgs-review report at all. I am also running a `nixpkgs-review` at the moment, on the machine I used before (now with `--cores 1 --max-jobs 1`) and `or-tools` failed to compile, as expected. Overall things look good, and merging this after my `nixpkgs-review` will come should be OK.
