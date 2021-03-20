From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] Update Haskell package set to Stackage Nightly 2021-03-21 (plus other fixes)
Date: Sat, 20 Mar 2021 12:55:34 +0000
Message-ID: <116965.c803314178@nixpkgs.nixlore.dev>
In-Reply-To: <116965@nixpkgs.nixlore.dev>
References: <116965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116965#issuecomment-803314178
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went thru
- `arbtt` (released with bumped testsuite deps as 0.11 - https://github.com/nomeata/arbtt/pull/54)
- `darcs` (cryptonite dep bump patch emailed upstream)
- `co-log` https://github.com/kowainik/co-log/pull/218
- `nix-diff` https://github.com/Gabriel439/nix-diff/pull/36

Tomorrow I'll take a look at `github`, `niv` and possibly `diagrams` if no one beats me to it.
