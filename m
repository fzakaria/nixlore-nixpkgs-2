From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage2: pass verbose flag from stage-1
Date: Thu, 03 Feb 2022 15:03:06 +0000
Message-ID: <157403.c1029080330@nixpkgs.nixlore.dev>
In-Reply-To: <157403@nixpkgs.nixlore.dev>
References: <157403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157403#issuecomment-1029080330
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the silence. I do have to re-do my PR since I accidentally deleted the original branch.
In that spirit, I think it might be a better idea to first do the `boot.verbose` route.

And after that gets merged maybe to a RFC about the kernel parameter change? I am not familiar with `nixpkgs` changes and how much can be done. This seems like quite a "big" change. It definitely changes current behavior of systems.
