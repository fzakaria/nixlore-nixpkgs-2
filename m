From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] haskellPackages: update stackage and hackage
Date: Tue, 26 Jul 2022 11:00:00 +0000
Message-ID: <182400.c1195333511@nixpkgs.nixlore.dev>
In-Reply-To: <182400@nixpkgs.nixlore.dev>
References: <182400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182400#issuecomment-1195333511
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@robx `hasql-dynamic-statements` [broke again](https://hydra.nixos.org/build/184882950/nixlog/2), is this a pure constraints issue? Do we just need to downgrade `hasql-dynamic-statements`?
