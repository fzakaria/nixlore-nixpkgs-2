From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: should nix.settings.trusted-users warn about root-equivalency?
Date: Sat, 22 Feb 2025 21:37:25 +0000
Message-ID: <231408.c2676413493@nixpkgs.nixlore.dev>
In-Reply-To: <231408@nixpkgs.nixlore.dev>
References: <231408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231408#issuecomment-2676413493
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On that note: [nix-health](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=nix-health) checks if the user is in Trusted Users and complains if not. (Without explaining anything).
