From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Tuxedo Control Center
Date: Fri, 09 Dec 2022 22:43:30 +0000
Message-ID: <132206.c1344857453@nixpkgs.nixlore.dev>
In-Reply-To: <132206@nixpkgs.nixlore.dev>
References: <132206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132206#issuecomment-1344857453
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Updating the Nix expressions to TCC 1.1.4 has also been a challenge and I didn't have time to figure out the issues. 1.1.4 hits some node2nix issues, that i don't understand yet.

I got version 1.2.2 (latest as of writing) working locally (well, and in one big ugly [commit](https://github.com/liketechnik/tuxedo-nixos/tree/update-1.2.2-and-fixes)). I am currently working on splitting the update into the update itself and various small fixes and tweaks. 

I hope to be able to open a PR in the [blitz/tuxedo-nixos](https://github.com/blitz/tuxedo-nixos) repository with the update in the following days :)
