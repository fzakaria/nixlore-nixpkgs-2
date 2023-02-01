From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmocka: enable tests and set broken for static
Date: Wed, 01 Feb 2023 18:22:02 +0000
Message-ID: <213625.r1279643087@nixpkgs.nixlore.dev>
In-Reply-To: <213625@nixpkgs.nixlore.dev>
References: <213625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213625#pullrequestreview-1279643087
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, builds for me, macos 10.15, nixos x86_64 inc. `pkgsi686Linux` variant. Unfortunately unable to test `pkgsMusl` variant as `cmake` is broken there at the moment :(

Reviewed-by: risicle <risicle@users.noreply.github.com>
