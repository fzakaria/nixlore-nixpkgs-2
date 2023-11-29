From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Draupnir: init at 1.85.1
Date: Wed, 29 Nov 2023 16:58:07 +0000
Message-ID: <222939.c1832336143@nixpkgs.nixlore.dev>
In-Reply-To: <222939@nixpkgs.nixlore.dev>
References: <222939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222939#issuecomment-1832336143
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm aware it builds, the problem is [IFD](https://nixos.org/manual/nix/unstable/language/import-from-derivation), which is not allowed in nixpkgs.
