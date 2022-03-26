From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cryptography-vectors: normalise attr name
Date: Sat, 26 Mar 2022 14:14:53 +0000
Message-ID: <165380.c1079702991@nixpkgs.nixlore.dev>
In-Reply-To: <165380@nixpkgs.nixlore.dev>
References: <165380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165380#issuecomment-1079702991
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While at it we could also consider dropping this package from pkgs/top-level/python-packages.nix. IMO it doesn't really belong there and it should be enough to expose it via (e.g.) `passthru.vectors`.

Good idea!
