From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRubyGem: fix bundix cross
Date: Thu, 02 Jun 2022 06:09:51 +0000
Message-ID: <175871.c1144475105@nixpkgs.nixlore.dev>
In-Reply-To: <175871@nixpkgs.nixlore.dev>
References: <175871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175871#issuecomment-1144475105
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, was building the wrong branch...

Built OK:

- nix build github:Artturin/nixpkgs/fixcross1#pkgsCross.aarch64-multiplatform.bundix
