From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc won't bootstrap on aarch64-linux anymore
Date: Tue, 15 Sep 2020 00:53:00 +0000
Message-ID: <97407.c692395204@nixpkgs.nixlore.dev>
In-Reply-To: <97407@nixpkgs.nixlore.dev>
References: <97407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97407#issuecomment-692395204
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up this segfault is reproducible in binfmt running on x86_64, cross-compiling to aarch64
