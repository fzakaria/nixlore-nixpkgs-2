From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linker failures when building Haskell libraries on macos
Date: Fri, 27 Aug 2021 14:53:25 +0000
Message-ID: <126042.c907262121@nixpkgs.nixlore.dev>
In-Reply-To: <126042@nixpkgs.nixlore.dev>
References: <126042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126042#issuecomment-907262121
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got the same error with `nix-2.4pre20210503_6d2553a`. Downgrading to `nix-2.3.10` helped.
