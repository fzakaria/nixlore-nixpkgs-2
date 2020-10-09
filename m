From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotify-unwrapped: 1.1.26.501.gbe11e53b-15 -> 1.1.42.622.gbd112320-37
Date: Fri, 09 Oct 2020 08:06:03 +0000
Message-ID: <99924.c706036288@nixpkgs.nixlore.dev>
In-Reply-To: <99924@nixpkgs.nixlore.dev>
References: <99924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99924#issuecomment-706036288
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatives are `nix run -f. spotify` (if you are using the experimental nix command) or `nix-build -A spotify; result/bin/spotify`.
