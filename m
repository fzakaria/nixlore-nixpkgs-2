From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix_2_10: enable LTO in GCC builds
Date: Fri, 15 Jul 2022 19:04:28 +0000
Message-ID: <181535.c1185825973@nixpkgs.nixlore.dev>
In-Reply-To: <181535@nixpkgs.nixlore.dev>
References: <181535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181535#issuecomment-1185825973
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've cherry-picked this into a PR that also bumps us to `2.10.3` and removes the alias changes, since they cause duplicated throws.

Folks can follow along in https://github.com/NixOS/nixpkgs/pull/181625

Thanks Thiago!
