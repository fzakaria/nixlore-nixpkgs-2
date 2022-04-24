From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] kde/gear: 21.12.3 -> 22.04.0
Date: Sun, 24 Apr 2022 00:14:26 +0000
Message-ID: <169600.c1107670757@nixpkgs.nixlore.dev>
In-Reply-To: <169600@nixpkgs.nixlore.dev>
References: <169600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169600#issuecomment-1107670757
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hqurve (or someone else) Can you review the PR, please? I think I finally managed to fix the build, rebased and `nixpkgs-review` is running again. Hopefully it won't affect enough packages to require `staging` and can be merged to `master` (maybe in time for 22.05?).

I decided that there wouldn't be a better moment to move `falkon` than now, so I did it as well. Please, let me know what do you think.
