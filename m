From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OSError: libgdal.so.32: cannot open shared object file: No such file or directory
Date: Sat, 18 Feb 2023 12:24:50 +0000
Message-ID: <216652.c1435658358@nixpkgs.nixlore.dev>
In-Reply-To: <216652@nixpkgs.nixlore.dev>
References: <216652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216652#issuecomment-1435658358
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

installing a library with nix never works, by design, see https://nixos.wiki/wiki/FAQ#I_installed_a_library_but_my_compiler_is_not_finding_it._Why.3F

What you should do to have python find gdal heavily depends on you precise use case. Please give more details about what you intend to achieve, and what steps you took towards this goal.
