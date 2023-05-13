From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.linux_stable: init as reference
Date: Sat, 13 May 2023 09:25:59 +0000
Message-ID: <231285.c1546606397@nixpkgs.nixlore.dev>
In-Reply-To: <231285@nixpkgs.nixlore.dev>
References: <231285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231285#issuecomment-1546606397
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternatively, if the `pkgs.linuxPackages_${foo}` aliases are not meant to be discouraged/deprecated, can they be moved from `aliases.nix` to `top-level.nix`?

I would be fine with this.  It might be worth asking whoever put them there what they think.
