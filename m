From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dmidecode: added recommended patches
Date: Thu, 17 Sep 2020 18:16:06 +0000
Message-ID: <97614.c694411444@nixpkgs.nixlore.dev>
In-Reply-To: <97614@nixpkgs.nixlore.dev>
References: <97614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97614#issuecomment-694411444
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you mean "update to unstable hasn't happened"?

The version number, with Nix, is only used by `nix-env` for upgrades of packages installed with `nix-env -i`. Any other uses I can think about and the version number of a package is largely ignored.
