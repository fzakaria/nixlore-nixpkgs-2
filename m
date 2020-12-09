From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Cassandra passthru tests
Date: Wed, 09 Dec 2020 21:08:03 +0000
Message-ID: <106441.r548609924@nixpkgs.nixlore.dev>
In-Reply-To: <106441@nixpkgs.nixlore.dev>
References: <106441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106441#pullrequestreview-548609924
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't comment on ``nixos/lib/testing-python.nix`` changes at all, so this is the rest:

* [x] Diff LGTM
* [x] Commits LGTM
* [x] Builds via ``nix-review`` & NixOS tests pass: ``nix-build ./nixpkgs/nixos/tests/cassandra.nix``
