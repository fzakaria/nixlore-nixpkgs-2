From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using allRefs results in a SEGV
Date: Tue, 24 May 2022 08:02:30 +0000
Message-ID: <174174.c1135541471@nixpkgs.nixlore.dev>
In-Reply-To: <174174@nixpkgs.nixlore.dev>
References: <174174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174174#issuecomment-1135541471
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @edolstra @thufschmitt maybe belongs in nixos/nix

It probably does, indeed (but I don’t have the right to move it).

I can’t reproduce it however, might be linked to some (inconsistent?) state in ~/.cache/nix
