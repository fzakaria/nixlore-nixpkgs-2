From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdesktop (telegram desktop): calls don't work on latest unstable (crash)
Date: Mon, 28 Jun 2021 16:26:25 +0000
Message-ID: <126285.c869827528@nixpkgs.nixlore.dev>
In-Reply-To: <126285@nixpkgs.nixlore.dev>
References: <126285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126285#issuecomment-869827528
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alufers https://nixos.wiki/wiki/Nixpkgs/Create_and_debug_packages should help with that. Personally I'd recommend git-clone + nix-shell/"nix run" but there are different approaches (so choose whatever fits your setup/workflow the best).
