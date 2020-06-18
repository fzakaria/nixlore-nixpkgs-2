From: "HanEmile" <HanEmile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin derivation upstream sources missing
Date: Thu, 18 Jun 2020 20:42:48 +0000
Message-ID: <91062.c646295314@nixpkgs.nixlore.dev>
In-Reply-To: <91062@nixpkgs.nixlore.dev>
References: <91062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91062#issuecomment-646295314
X-GitHub-Login: HanEmile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just realized that the version specified in the nixpkgs [is indeed right, specifying 9.5](https://github.com/NixOS/nixpkgs/blob/01d4e2fe332420684803170597d1b88e9f826303/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix#L93), but my local one was not right.
