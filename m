From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc622Bootstrap: support aarch64-linux and riscv64-linux
Date: Sat, 12 Dec 2026 19:41:01 +0000
Message-ID: <595759.c7658533329@nixpkgs.nixlore.dev>
In-Reply-To: <595759@nixpkgs.nixlore.dev>
References: <595759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595759#issuecomment-7658533329
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.  Could you run `nix-build -A haskell.compiler.ghc622Bootstrap` on riscv64-linux with this branch and report whether `ghc --version` works?
