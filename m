From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.0.26 -> 2.0.36
Date: Tue, 04 Aug 2020 03:49:40 +0000
Message-ID: <94635.r460477172@nixpkgs.nixlore.dev>
In-Reply-To: <94635@nixpkgs.nixlore.dev>
References: <94635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94635#pullrequestreview-460477172
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested by running `nix-build -A awscli2 https://github.com/davegallant/nixpkgs/archive/5e11e57c61cd9af4d9d8db62ded55bf948fcc4cb.tar.gz` and then running a couple of commands against my AWS account.

Reviewed-by: endgame <endgame@users.noreply.github.com>
