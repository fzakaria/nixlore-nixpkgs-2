From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry2nix: fix override bootstrapped-pip
Date: Mon, 27 Feb 2023 19:41:12 +0000
Message-ID: <218399.c1446956871@nixpkgs.nixlore.dev>
In-Reply-To: <218399@nixpkgs.nixlore.dev>
References: <218399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218399#issuecomment-1446956871
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should probably go upstream as well: https://github.com/nix-community/poetry2nix/blob/master/overrides/default.nix

It's really not ideal to have to manage the source code in two places.
