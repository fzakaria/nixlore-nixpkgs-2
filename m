From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] util-linux: 2.38.1 -> 2.39, add darwin support
Date: Mon, 22 May 2023 23:11:29 +0000
Message-ID: <232713.c1558169353@nixpkgs.nixlore.dev>
In-Reply-To: <232713@nixpkgs.nixlore.dev>
References: <232713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232713#issuecomment-1558169353
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to run `nixpkgs-review` in a Linux VM, but a `nix-env` subcommand kept being killed by signal 9. I assume it runs out of memory.
