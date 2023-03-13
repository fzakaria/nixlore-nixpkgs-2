From: "stehessel" <stehessel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: allow local networking in darwin tests
Date: Mon, 13 Mar 2023 19:32:03 +0000
Message-ID: <220887.c1466827405@nixpkgs.nixlore.dev>
In-Reply-To: <220887@nixpkgs.nixlore.dev>
References: <220887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220887#issuecomment-1466827405
X-GitHub-Login: stehessel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I had to open a couple of these over recent weeks. Maybe one the maintainers could comment on whether changing the default setting in https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/make-derivation.nix#L145 would be reasonable.
