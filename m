From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable display core support for all amd gpus
Date: Wed, 13 Jan 2021 10:07:33 +0000
Message-ID: <109105.c759345162@nixpkgs.nixlore.dev>
In-Reply-To: <109105@nixpkgs.nixlore.dev>
References: <109105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109105#issuecomment-759345162
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Kernel rebuilds don't hold up anything

I needed to compile several kernels over the last days and it always held up my review cycle by hours if I did not skip those PRs.

> testing other PRs

It does for kernel modules. If nixpkgs-review starts to build 5 kernels for me then I can't check kernel modules at all.

So I am not a big fan of this.
