From: "BenediktBroich" <BenediktBroich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: nix-update-script
Date: Thu, 29 Jun 2023 06:52:29 +0000
Message-ID: <216321.c1612515273@nixpkgs.nixlore.dev>
In-Reply-To: <216321@nixpkgs.nixlore.dev>
References: <216321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216321#issuecomment-1612515273
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here you can find the source: [nix-update-script](https://github.com/NixOS/nixpkgs/blob/master/pkgs/common-updater/nix-update.nix)
So basically it runns [nix-update](https://github.com/Mic92/nix-update) on your package with some [extra flags](https://github.com/Mic92/nix-update/pull/115).
