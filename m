From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC: 8.10.4 -> 8.10.5
Date: Mon, 07 Jun 2021 12:39:06 +0000
Message-ID: <125936.c855889673@nixpkgs.nixlore.dev>
In-Reply-To: <125936@nixpkgs.nixlore.dev>
References: <125936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125936#issuecomment-855889673
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that this doesn't make us ready for `aarch64-darwin` yet — we'll need to package GHC 8.10.5 binary as well.
> 
> I first want to collect some data points on the viability of this GHC release for our package set (since stackage nightly hasn't even touched this GHC version yet). We still may have to revert this if some unforeseen regression turns up.

Best to open an issue to track progress :)
