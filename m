From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310: init at 3.10a1
Date: Fri, 13 Nov 2020 01:00:31 +0000
Message-ID: <100384.c726437626@nixpkgs.nixlore.dev>
In-Reply-To: <100384@nixpkgs.nixlore.dev>
References: <100384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100384#issuecomment-726437626
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah nix-shell with a derivation for a reproducible development environment makes more sense than nix-env, maybe there's a some packages that aren't meant to be used with `nix-env`.
