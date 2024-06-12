From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: sent a warning and alias it to transmission_3
Date: Wed, 12 Jun 2024 08:38:35 +0000
Message-ID: <258058.r2112343896@nixpkgs.nixlore.dev>
In-Reply-To: <258058@nixpkgs.nixlore.dev>
References: <258058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258058#pullrequestreview-2112343896
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is another reference to `pkgs.transmission` in `nixosTests.transmission`:

https://github.com/NixOS/nixpkgs/blob/c94ae9bb5dcb367937c99ceda87ff49e7b7b253e/nixos/tests/all-tests.nix#L980
