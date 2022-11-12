From: "phrogg" <phrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfc465cn[lpr,cupswrapper]: init at 1.0.1-1
Date: Sat, 12 Nov 2022 22:30:36 +0000
Message-ID: <200773.c1312586587@nixpkgs.nixlore.dev>
In-Reply-To: <200773@nixpkgs.nixlore.dev>
References: <200773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200773#issuecomment-1312586587
X-GitHub-Login: phrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, welcome to nixpkgs!
>
> We need references to those two packages in `pkgs/top-level/all-packages.nix`, then others can `nix-build -A <attribute>` to build them.
>
> We also require individual commits per attribute you are touching, so that would be one for adding yourself as a maintainer, then one for each package.
>
> Thanks!

Thanks for the heads-up. I did as told, :) This also explains why I had problem installing my own package while testing :P
