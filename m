From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xgboost 2.0.0 fails on darwin
Date: Wed, 18 Oct 2023 01:14:29 +0000
Message-ID: <257752.c1767443909@nixpkgs.nixlore.dev>
In-Reply-To: <257752@nixpkgs.nixlore.dev>
References: <257752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257752#issuecomment-1767443909
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can reproduce from my branch directly, with: 
```
nix build github:nviets/nixpkgs/bce262b71a40582567e0ca6128b6fe4564026d0b#xgboost
```
