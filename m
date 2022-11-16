From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-llvm-cov: fix tests, mark broken as needed
Date: Wed, 16 Nov 2022 04:45:17 +0000
Message-ID: <197478.c1316335880@nixpkgs.nixlore.dev>
In-Reply-To: <197478@nixpkgs.nixlore.dev>
References: <197478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197478#issuecomment-1316335880
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, except for one thing I think is worth mentioning: what do you think about splitting this into two (three...?) commits: one that fixes the tests, one that marks it as broken, and *maybe* another that adds you as a maintainer (unless you want to roll that one into the first one)?

Not sure, is that too nitpicky?
