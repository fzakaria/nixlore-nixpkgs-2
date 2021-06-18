From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build python3Packages.pecan
Date: Fri, 18 Jun 2021 11:44:56 +0000
Message-ID: <127290.c863978376@nixpkgs.nixlore.dev>
In-Reply-To: <127290@nixpkgs.nixlore.dev>
References: <127290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127290#issuecomment-863978376
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should make a PR applying https://github.com/pecan/pecan/commit/a520bd544c0b02a02dbf692b8d6e2f7a503ee6d4 using `fetchpatch` and consider making yourself a maintainer.
