From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghcHEAD: disable DWARF on non x86
Date: Tue, 18 May 2021 00:51:13 +0000
Message-ID: <123377.c842740624@nixpkgs.nixlore.dev>
In-Reply-To: <123377@nixpkgs.nixlore.dev>
References: <123377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123377#issuecomment-842740624
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like ofborg successfully built this on x86-64 linux, so I'll merge in and see what hydra thinks about this on aarch64.

Thanks for looking into this!
