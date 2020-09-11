From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-install: add support for flakes
Date: Fri, 11 Sep 2020 16:01:34 +0000
Message-ID: <95194.c691180162@nixpkgs.nixlore.dev>
In-Reply-To: <95194@nixpkgs.nixlore.dev>
References: <95194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95194#issuecomment-691180162
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `jq` is still missing from https://github.com/NixOS/nixpkgs/blob/607f5a6755dddb0b6ecce5bb227234db1a527501/nixos/modules/installer/tools/tools.nix#L25 (just stumbled upon this, as `jq` is not in my default `PATH`)
