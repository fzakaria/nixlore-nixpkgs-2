From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: initial package
Date: Mon, 23 Nov 2020 21:25:38 +0000
Message-ID: <104704.c732435721@nixpkgs.nixlore.dev>
In-Reply-To: <104704@nixpkgs.nixlore.dev>
References: <104704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104704#issuecomment-732435721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
hash mismatch in fixed-output derivation '/nix/store/6l6ngbzzmn0pb2zili1bd0ras6hjwc17-wezterm-3bd8d8c84591f4d015ff9a47ddb478e55c231fda-vendor.tar.gz':
  wanted: sha256:0ri79aiipy93dabiwp1jgsy1pgwrdr38n6wrp5j568m7cqbdrmwn
  got:    sha256:1s1pr7dygizhgsblwrizij10dx2hg8jl32gf8ygdq2x69bvzldmk
cannot build derivation '/nix/store/ly065byvlja9r88c91y1xqcq69kz8y9c-wezterm-3bd8d8c84591f4d015ff9a47ddb478e55c231fda.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zs36n38l4n0spzr4mm7s5an60103m8lq-env.drv': 1 dependencies couldn't be built
```
