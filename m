From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CoqIDE broken
Date: Wed, 21 Aug 2024 10:30:37 +0000
Message-ID: <248714.c2301712224@nixpkgs.nixlore.dev>
In-Reply-To: <248714@nixpkgs.nixlore.dev>
References: <248714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248714#issuecomment-2301712224
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I include with the `coq` package as well then `coqide` starts

```sh
nix-shell -p coq coqPackages.coqide --command coqide
```
