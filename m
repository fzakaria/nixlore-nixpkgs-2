From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Sun, 07 Nov 2021 16:49:18 +0000
Message-ID: <144197.c962643878@nixpkgs.nixlore.dev>
In-Reply-To: <144197@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#issuecomment-962643878
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to be a proper regression. I've reported it as a Nix issue [NixOS/nix#5495](https://github.com/NixOS/nix/issues/5495)
> 
> Tbh, I think we're pretty far along and only one regression for 2 years of development would be pretty good.

There's also https://github.com/NixOS/nix/issues/5509, do you think it could be the same underlying issue or another regression? (either way, it's a great result if these are the only ones :) )

btw. the issue I linked impacts at least one package in Nixpkgs (bloop).
