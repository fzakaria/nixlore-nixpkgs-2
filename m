From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bear: fix
Date: Mon, 19 Jun 2023 07:53:44 +0000
Message-ID: <238531.c1596687753@nixpkgs.nixlore.dev>
In-Reply-To: <238531@nixpkgs.nixlore.dev>
References: <238531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238531#issuecomment-1596687753
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding backport labels back to 22.11, because that's [the version that Nix's flake pins to](https://github.com/NixOS/nix/blob/8f6255b86ac9c29bd96744300e5e26f989e1e2d5/flake.nix#L4) and it's awkward for Nix's hacking instructions to not work because of a package bug.
