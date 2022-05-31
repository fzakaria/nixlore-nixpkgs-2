From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rmfuse: don't use poetry2nix
Date: Tue, 31 May 2022 20:19:30 +0000
Message-ID: <175552.c1142602736@nixpkgs.nixlore.dev>
In-Reply-To: <175552@nixpkgs.nixlore.dev>
References: <175552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175552#issuecomment-1142602736
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda Thanks, that does seem like a promising way forward. [The discussion of a similar issue on the Haskell packaging side of things](https://discourse.nixos.org/t/packages-marked-as-broken-should-come-with-an-explanation/19187) also had some interesting thoughts on lock files and the general question of how best to deal with security and breakage for any lang2nix system.
