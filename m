From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.NetServer: 2.009 -> 2.014
Date: Thu, 14 Sep 2023 09:19:14 +0000
Message-ID: <254622.c1719076353@nixpkgs.nixlore.dev>
In-Reply-To: <254622@nixpkgs.nixlore.dev>
References: <254622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254622#issuecomment-1719076353
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for updating this

is the intention that this package provides the same functionality that `IOSocketINET6` does? after briefly browsing the docs it looks like it maybe can, though not a drop-in replacement

assuming i have understood the docs correctly what would your thoughts be to resolve https://github.com/NixOS/hydra/issues/1297? sounds like it would require some work on `hydra` itself?

i *really* appreciate you looking at this @stigtsp ❤️
