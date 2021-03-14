From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: fix checkout_ref() for "dumb http" repositories
Date: Sun, 14 Mar 2021 07:52:53 +0000
Message-ID: <116289.c798856287@nixpkgs.nixlore.dev>
In-Reply-To: <116289@nixpkgs.nixlore.dev>
References: <116289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116289#issuecomment-798856287
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116289` at 15364cb1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- haskellPackages.update-nix-fetchgit
- update-nix-fetchgit

  9 packages built successfully:

- bundix <https://gist.github.com/1efc6ea259ebda61e5b1ed105cbb9f70>
- cabal2nix
- crate2nix <https://gist.github.com/b8abb499d08eff5730ec809834ba5b5e>
- dep2nix <https://gist.github.com/b1177d96e5782b57b7e53aa4161e2b03>
- go2nix <https://gist.github.com/0e9db972a017a3f4f347f8eec8886cb5>
- nix-prefetch-git <https://gist.github.com/f2a8dab2848947f7d44273602a802505>
- nix-prefetch-scripts <https://gist.github.com/866d52208ef8f99f1a65f7784b6df851>
- nix-update-source <https://gist.github.com/53feaf7c3ab2451bd33f71363d1b005f>
- vgo2nix <https://gist.github.com/9a3d42e26c82f413dfa3e57721ce9c3a>

--------

Result of `nixpkgs-review pr 116289` at 15364cb1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built successfully:

- bundix <https://gist.github.com/5729f0c7377f631ffed3ef8e7b2f44fd>
- cabal2nix
- crate2nix <https://gist.github.com/37872bc5c2ed604c3e6623a0f76623ad>
- crystal2nix <https://gist.github.com/7ba386979a49081688ffebb011427eb2>
- dep2nix <https://gist.github.com/b5fe3e63fe165b0cb5f03e9cb080cf1b>
- go2nix <https://gist.github.com/a330905377d32944db9b8fe577918bc1>
- haskellPackages.update-nix-fetchgit <https://gist.github.com/e19cd717eb08476eecbc234e94571207>
- nix-prefetch-git <https://gist.github.com/dc379d70821f9598bed6cca45681ec05>
- nix-prefetch-scripts <https://gist.github.com/9513f7537eb47e96dcfcad1e9344b1f1>
- nix-update-source <https://gist.github.com/d95d1b627b23aa89ebb7cbefe120a74b>
- update-nix-fetchgit <https://gist.github.com/a2e0ea3a8b4c191cc4c1cfded87d3f0a>
- vgo2nix <https://gist.github.com/dc0e455429d574f94cd00a09c669712a>
