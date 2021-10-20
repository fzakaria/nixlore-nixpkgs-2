From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] configuration-ghc-9.2.x.nix: jailbreak `constraints` to fix build
Date: Wed, 20 Oct 2021 23:35:35 +0000
Message-ID: <142420.c948113317@nixpkgs.nixlore.dev>
In-Reply-To: <142420@nixpkgs.nixlore.dev>
References: <142420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142420#issuecomment-948113317
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `haskell.packages.ghc921.constraints` is at least building on x86_64-linux, so this LGTM!

Thanks.  We really appreciate these 9.2 fixes!
