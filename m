From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mir: 2.14.1 -> 2.15.0
Date: Fri, 10 Nov 2023 22:08:07 +0000
Message-ID: <255029.c1806502036@nixpkgs.nixlore.dev>
In-Reply-To: <255029@nixpkgs.nixlore.dev>
References: <255029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255029#issuecomment-1806502036
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://hydra.nixos.org/build/240123241, hence part of #265948.

Result of `nixpkgs-review pr 255029` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- mir
- mir.dev
- miriway

miriway.passhtu.tests passes, and runs fine on my machine.
