From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: native riscv64-linux: error: cannot bootstrap GHC on this platform ('riscv64-linux' with libc 'defaultLibc')
Date: Sun, 14 May 2023 15:26:18 +0000
Message-ID: <231537.c1546924577@nixpkgs.nixlore.dev>
In-Reply-To: <231537@nixpkgs.nixlore.dev>
References: <231537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231537#issuecomment-1546924577
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds... rough. To be honest, I'm not a big Haskell person, I'm not even sure what in my toplevel requires it... I'm a bit surprised that the situation is still seemingly so behind for GHC. Even Go seems to be gearing up for publishing riscv64-linux releases. Just wanted to raise a risc-y flag.

Hope things improve and much appreciation to Haskell folks and Haskell nixpkgs maintainers! <3
