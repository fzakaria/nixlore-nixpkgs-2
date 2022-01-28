From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poke: 1.4 -> 2.0
Date: Fri, 28 Jan 2022 11:20:03 +0000
Message-ID: <157108.c1024119594@nixpkgs.nixlore.dev>
In-Reply-To: <157108@nixpkgs.nixlore.dev>
References: <157108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157108#issuecomment-1024119594
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > how do I test the updateScript (sry, never used) ?
> 
> Temporarily revert the update, then run `nix-shell maintainers/scripts/update.nix --argstr package poke` I think.

Yeah, that's exactly the command I used to update `poke`.
