From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310: init at 3.10a1
Date: Fri, 13 Nov 2020 00:10:59 +0000
Message-ID: <100384.c726419649@nixpkgs.nixlore.dev>
In-Reply-To: <100384@nixpkgs.nixlore.dev>
References: <100384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100384#issuecomment-726419649
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's not meant to be used, it's probably an issue that affects Linux as well, on distributions other than nixos: if I run `nix-env --install python3` on ubuntu I'll also get `python3-3.10.0a1`, and it sounds like even though it builds correctly, it doesn't function correctly.
