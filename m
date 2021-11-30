From: "kvark" <kvark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bikeshed: init at 3.3.2 & its dependencies
Date: Tue, 30 Nov 2021 17:37:20 +0000
Message-ID: <147036.rc759513783@nixpkgs.nixlore.dev>
In-Reply-To: <147036.rc757456234@nixpkgs.nixlore.dev>
References: <147036@nixpkgs.nixlore.dev> <147036.rc757456234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147036#discussion_r759513783
X-GitHub-Login: kvark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bikeshed/default.nix b/pkgs/applications/misc/bikeshed/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    pygments
> +    requests
> +    result
> +    setuptools
> +    tenacity
> +    widlparser
> +  ];
> +

That works!
