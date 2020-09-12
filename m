From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] glibc: 2.31 -> 2.32
Date: Sat, 12 Sep 2020 08:04:23 +0000
Message-ID: <95089.c691440490@nixpkgs.nixlore.dev>
In-Reply-To: <95089@nixpkgs.nixlore.dev>
References: <95089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95089#issuecomment-691440490
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current evaluation is based on a staging-next commit that exactly has evaluation as well: https://hydra.nixos.org/eval/1612151?compare=1611941#tabs-now-fail

I'd hope that the current state is good enough for merging, but we'll see more after the rebuilds progress further.  It certainly does not need to solve regressions in every single package.
