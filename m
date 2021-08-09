From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: Rename `llvm` argument to `libllvm` for consistency.
Date: Mon, 09 Aug 2021 15:21:43 +0000
Message-ID: <133261.r725511414@nixpkgs.nixlore.dev>
In-Reply-To: <133261@nixpkgs.nixlore.dev>
References: <133261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133261#pullrequestreview-725511414
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a quick heads-up that `pkgs/development/compilers/llvm/git/compiler-rt/default.nix` is missing (I wonder if a brief `pkgs/development/compilers/llvm/README.md` would help because this happens often).
