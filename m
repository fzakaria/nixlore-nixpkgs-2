From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] duckdb: 0.8.1 -> 0.9.0
Date: Sun, 01 Oct 2023 17:24:47 +0000
Message-ID: <257452.c1742145457@nixpkgs.nixlore.dev>
In-Reply-To: <257452@nixpkgs.nixlore.dev>
References: <257452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257452#issuecomment-1742145457
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I feel pretty good about the state of things now — this PR can build `duckdb`, `python310Packages.duckdb`, `python310Packages.duckdb-engine`, `python310Packages.ibis-framework`, `sbclPackages.duckdb` on my `aarch64-darwin` machine. Thanks for the pointers, @robert-manchester!
