From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appimage: support pname+version for wrapType2
Date: Thu, 28 Oct 2021 13:18:08 +0000
Message-ID: <143347.c953836518@nixpkgs.nixlore.dev>
In-Reply-To: <143347@nixpkgs.nixlore.dev>
References: <143347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143347#issuecomment-953836518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> only for wrapType2
>
> ```
> nix-repl> appimageTools.extract { src = <...>; }
> «derivation /nix/store/6nzsr53snpnl9ps95lkv5livckj2bvg9---extracted.drv»
> ```
You can use that function without being wrapped in wrapType2?
