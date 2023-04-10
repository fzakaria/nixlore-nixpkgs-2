From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authy: 2.2.2 -> 2.2.3
Date: Mon, 10 Apr 2023 14:34:43 +0000
Message-ID: <225550.rc1161772876@nixpkgs.nixlore.dev>
In-Reply-To: <225550.patch.cf7dd8078fb2@nixpkgs.nixlore.dev>
References: <225550@nixpkgs.nixlore.dev> <225550.patch.cf7dd8078fb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225550#discussion_r1161772876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1,60 +1,60 @@
> [...]
> -         nix-build lib/tests/maintainers.nix
> +  When editing this file:
> +  * keep the list alphabetically sorted
> +  * test the validity of the format with:
> +  nix-build lib/tests/maintainers.nix
> 
> -    See `./scripts/check-maintainer-github-handles.sh` for an example on how to work with this data.
> +  See `./scripts/check-maintainer-github-handles.sh` for an example on how to work with this data.

Please remove those formatting changes
