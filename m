From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flightgear, simgear: 2020.4.{4,6} -> 2020.4.8
Date: Wed, 21 Apr 2021 02:56:58 +0000
Message-ID: <119763.c823740704@nixpkgs.nixlore.dev>
In-Reply-To: <119763@nixpkgs.nixlore.dev>
References: <119763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119763#issuecomment-823740704
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange... when I run `nix-review` I get the following error:
```
hash mismatch in fixed-output derivation '/nix/store/pk6dsphvhbnj2lqykdrrma8988dk9vvf-simgear-2020.3.8.tar.bz2':
  wanted: sha256:0rvmg7dy4vlqqaqdfakfrh0yxaj3dlfawqsi88zbgfqgsdbicxsi
  got:    sha256:1vc97w0kvchxzlf0v7nn1fzx7pi0ih29cdqd6r7rg1y6parqa6i5
```
