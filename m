From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add stateDir type
Date: Sun, 07 Nov 2021 10:59:17 +0000
Message-ID: <141730.c962589442@nixpkgs.nixlore.dev>
In-Reply-To: <141730@nixpkgs.nixlore.dev>
References: <141730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141730#issuecomment-962589442
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It actually asks for something that can be coerced to a string and that starts with `/`: https://github.com/NixOS/nixpkgs/blob/master/lib/types.nix#L362
