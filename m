From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setuptools-scm: 6.0.1 -> 6.3.1, enable tests
Date: Sat, 04 Sep 2021 19:08:35 +0000
Message-ID: <136644.c913024273@nixpkgs.nixlore.dev>
In-Reply-To: <136644@nixpkgs.nixlore.dev>
References: <136644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136644#issuecomment-913024273
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is pretty baffling, though TBH I generally find `poetry2nix` fairly baffling. I note https://github.com/NixOS/nixpkgs/blob/ecd1d6745d4b1c7e58109b048b9633763bb22fb0/pkgs/development/tools/poetry2nix/poetry2nix/mk-poetry-dep.nix#L94 - could it be that this has just broken their workaround?
