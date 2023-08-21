From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] gcc: deduplicate version expressions
Date: Mon, 21 Aug 2023 06:34:53 +0000
Message-ID: <249707.c1685733384@nixpkgs.nixlore.dev>
In-Reply-To: <249707@nixpkgs.nixlore.dev>
References: <249707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249707#issuecomment-1685733384
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Likewise, the `fixing the GLIBC_DYNAMIC_LINKER...` part of `postPatch` will be made massively simpler by not worrying about keeping all the whitespace exactly the same.

Found here:

- https://github.com/NixOS/nixpkgs/pull/250498
