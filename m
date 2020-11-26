From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo-geth: 2020.11.03 -> 2020.11.04
Date: Thu, 26 Nov 2020 13:54:12 +0000
Message-ID: <105032.c734311149@nixpkgs.nixlore.dev>
In-Reply-To: <105032@nixpkgs.nixlore.dev>
References: <105032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105032#issuecomment-734311149
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
hash mismatch in fixed-output derivation '/nix/store/88ci4b5hviz0r3qxcsslb9226mcw22fi-source':
  wanted: sha256:1d7nxxrf53yv3dsm88p5n947sdzz7sq4h7nm3kshm9124z5ilvby
  got:    sha256:1iidj7cvpazk2v419l6k7h67rkx0mni3fcxfjpwrp0815fy1c2ri
cannot build derivation '/nix/store/9skz88f1n2chwnwghlmcn4snnwngxkp7-turbo-geth-2020.11.04-go-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6qh1whbbf5cxrkvk3kfjdfijsk6v3g9x-turbo-geth-2020.11.04.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zbyi1d7vywng9iccsfcxvagsq05cb2f5-env.drv': 1 dependencies couldn't be built
```
