From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghcHEAD: 9.3.20210504 -> 9.3.20210806
Date: Tue, 10 Aug 2021 01:39:59 +0000
Message-ID: <133309.c895663205@nixpkgs.nixlore.dev>
In-Reply-To: <133309@nixpkgs.nixlore.dev>
References: <133309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133309#issuecomment-895663205
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! This seems reasonable, and it looks like it is building at least on Linux.

@utdemir I'll go ahead and merge this in, but can you keep an eye on Hydra and/or https://github.com/cdepillabout/nix-haskell-updates-status the next 24 hours or so to make sure that this doesn't cause any additional breakage?
