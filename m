From: "cimm" <cimm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: KWordQuiz
Date: Wed, 03 Apr 2024 19:40:35 +0000
Message-ID: <253021.c2035436570@nixpkgs.nixlore.dev>
In-Reply-To: <253021@nixpkgs.nixlore.dev>
References: <253021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253021#issuecomment-2035436570
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, the [package](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/kde/gear/kwordquiz/default.nix) is now in [unstable](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=KWordQuiz) and can be installed via `nix-shell -p kdePackages.kwordquiz`. I tried it, and it seems to work fine.

@hervyqa, I will close this issue. Feel free to reopen if you think something is missing.
