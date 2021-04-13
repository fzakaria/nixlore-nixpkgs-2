From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Tue, 13 Apr 2021 01:46:23 +0000
Message-ID: <118269.c818370555@nixpkgs.nixlore.dev>
In-Reply-To: <118269@nixpkgs.nixlore.dev>
References: <118269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269#issuecomment-818370555
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The following issues got detected with the above build packages.
> Please fix at least the ones listed with your changed packages:
>
> _9pfs:
> warning: EvalError
> Cannot evaluate attribute ‘_9pfs’ in ‘/nix/store/5ir3f3lhhgxd8216m3p22w9s9q5idihj-nixpkgs’.

I'm not sure what the problem is with 9pfs. It builds just fine for me on both Darwin and NixOS.
