From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bozohttpd: init
Date: Mon, 24 May 2021 00:49:36 +0000
Message-ID: <124210.c846661251@nixpkgs.nixlore.dev>
In-Reply-To: <124210@nixpkgs.nixlore.dev>
References: <124210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124210#issuecomment-846661251
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose we'd need to generalize it to support `/pkgsrc` as well and of course expose it, but this seems all very possible and worthwhile.

<https://github.com/NixOS/nixpkgs/blob/db9dd99b6c11c0017e8de6859f44ce5a867161ce/pkgs/os-specific/bsd/netbsd/default.nix#L10-L15>
