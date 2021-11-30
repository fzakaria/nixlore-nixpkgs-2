From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.5.1 -> 0.6.0
Date: Tue, 30 Nov 2021 20:25:27 +0000
Message-ID: <148040.c982991672@nixpkgs.nixlore.dev>
In-Reply-To: <148040@nixpkgs.nixlore.dev>
References: <148040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148040#issuecomment-982991672
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nicer with a changelog https://github.com/neovim/neovim/releases/tag/v0.6.0 . 

For some reason  `nixpkgs-review pr 148040` returns with `HTTP Error 401: Unauthorized` so if anyone else can run it

it passes `nix-build -A neovim.tests` and the binary worked fine.
