From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pnpm
Date: Sat, 15 May 2021 18:43:09 +0000
Message-ID: <122135.c841706964@nixpkgs.nixlore.dev>
In-Reply-To: <122135@nixpkgs.nixlore.dev>
References: <122135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122135#issuecomment-841706964
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, thank you, I was testing `nix-env -iA nodePackages_latest.pnpm` which does not put in `PATH`, but I see `nix-env -iA nodePackages.pnpm` does.
