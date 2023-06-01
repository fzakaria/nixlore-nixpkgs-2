From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: native riscv64-linux: error: cannot bootstrap GHC on this platform ('riscv64-linux' with libc 'defaultLibc')
Date: Thu, 01 Jun 2023 17:00:58 +0000
Message-ID: <231537.c1572435174@nixpkgs.nixlore.dev>
In-Reply-To: <231537@nixpkgs.nixlore.dev>
References: <231537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231537#issuecomment-1572435174
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, while interested, I'm reluctant, mostly due to my own Haskell ignorance. For example, skimming this issue, https://gitlab.haskell.org/ghc/ghc/-/issues/16783, points to an in-progress effort for native riscv64 code generation, and I simply don't have the context for knowing if that's a pre-requisite for a "riscv64-linux bindist" to bootstrap with.
