From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geth: initial service
Date: Sun, 21 Feb 2021 21:26:28 +0000
Message-ID: <106983.c782929629@nixpkgs.nixlore.dev>
In-Reply-To: <106983@nixpkgs.nixlore.dev>
References: <106983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106983#issuecomment-782929629
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not want to rename the package to to `geth`.
Geth is just one of the binaries in this package and the upstream repository name is `go-ethereum`.

I would be fine with an alias mapping `geth` to `go-ethereum`.
