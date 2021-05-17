From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename `nixos-rebuild` to `nixos`
Date: Mon, 17 May 2021 09:39:01 +0000
Message-ID: <122715.c842178928@nixpkgs.nixlore.dev>
In-Reply-To: <122715@nixpkgs.nixlore.dev>
References: <122715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122715#issuecomment-842178928
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar what's the 10% we'd have to drop?

I'd like to point out that the current bash script is pretty spaghetti-like as it is, with the handling of flake and legacy modes, so I don't know how much more complexity it can take, before a refactor.
