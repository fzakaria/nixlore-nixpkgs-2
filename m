From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {ryujinx,yuzu-ea,yuzu-mainline}: bump
Date: Wed, 07 Jul 2021 03:05:05 +0000
Message-ID: <129492.c875235188@nixpkgs.nixlore.dev>
In-Reply-To: <129492@nixpkgs.nixlore.dev>
References: <129492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129492#issuecomment-875235188
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 129492` at [32b01d8](https://github.com/NixOS/nixpkgs/commit/32b01d8c192e6838dee84c94305cf151c6d03de5) run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 2 packages failed to build:
> * [yuzu-ea](https://gist.github.com/84718ae402dec358041335eb86b75c4a)
> * [yuzu-mainline](https://gist.github.com/de840591a21c807fe7c1cad0bf890c29)
> 
> Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
> Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

yuzu currently does not support aarch64, so I marked it as broken on there.
