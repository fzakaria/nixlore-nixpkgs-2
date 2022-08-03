From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luaunit: init at 3.4-1
Date: Wed, 03 Aug 2022 06:35:04 +0000
Message-ID: <184892.c1203542434@nixpkgs.nixlore.dev>
In-Reply-To: <184892@nixpkgs.nixlore.dev>
References: <184892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184892#issuecomment-1203542434
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > propagated build inputs in the generated expression containing lua twice.
> 
> It's fine I think. it will be deduplicater later.

Hm, ok. Nix refused to evaluate my branch, when leaving it like that.
But I'm not the expert here.
