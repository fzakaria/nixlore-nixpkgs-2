From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Implement check to disallow `pkgs/by-name` package definitions in `all-packages.nix` with an empty argument
Date: Thu, 12 Oct 2023 00:48:33 +0000
Message-ID: <256792.c1758746351@nixpkgs.nixlore.dev>
In-Reply-To: <256792@nixpkgs.nixlore.dev>
References: <256792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256792#issuecomment-1758746351
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While there's no current violations of this (I thought there was one, but [turns out it was a fake](https://github.com/NixOS/nixpkgs/pull/254316#discussion_r1355919397)), this is a good exercise for future increases in CI strictness.
