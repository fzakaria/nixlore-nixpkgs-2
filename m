From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] catppuccin-sddm: init unstable-2022-12-03
Date: Mon, 03 Jul 2023 13:58:31 +0000
Message-ID: <240990.rc1250933856@nixpkgs.nixlore.dev>
In-Reply-To: <240990.patch.b751f852a7dd@nixpkgs.nixlore.dev>
References: <240990@nixpkgs.nixlore.dev> <240990.patch.b751f852a7dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240990#discussion_r1250933856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1,61 +1,61 @@
> [...]
> +  When editing this file:
> +  * keep the list alphabetically sorted, check with:
> +  nix-instantiate --eval maintainers/scripts/check-maintainers-sorted.nix
> +  * test the validity of the format with:
> +  nix-build lib/tests/maintainers.nix
> 
> -    See `./scripts/check-maintainer-github-handles.sh` for an example on how to work with this data.
> +  See `./scripts/check-maintainer-github-handles.sh` for an example on how to work with this data.

Please remove those formatting changes
