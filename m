From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: add stdenvBootstrapTools to top-level.nix
Date: Mon, 18 Jul 2022 20:25:38 +0000
Message-ID: <168650.c1188269844@nixpkgs.nixlore.dev>
In-Reply-To: <168650@nixpkgs.nixlore.dev>
References: <168650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168650#issuecomment-1188269844
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > OMG, this somehow caused removal of the jobs on Hydra and noone's noticed for months?
> 
> Doesn't Hydra email the `meta.maintainers` of the removed packages when that happens?

Hydra hasn't emailed in years, AFAIK.
