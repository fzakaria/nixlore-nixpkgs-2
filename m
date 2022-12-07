From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libredwg: 0.12.4 -> 0.12.5
Date: Wed, 07 Dec 2022 13:51:34 +0000
Message-ID: <204548.r1208456949@nixpkgs.nixlore.dev>
In-Reply-To: <204548@nixpkgs.nixlore.dev>
References: <204548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204548#pullrequestreview-1208456949
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixpgs-review` happy on x86_84 and I did a few high level functional tests: it looks good.

Upstream changelog seems also quite reasonable for backports.

Result of `nixpkgs-review pr 204548` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- libredwg
- python310Packages.libredwg
- python39Packages.libredwg

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
