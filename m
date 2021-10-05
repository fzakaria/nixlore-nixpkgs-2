From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jaeger-client: init 4.6.1
Date: Tue, 05 Oct 2021 20:37:49 +0000
Message-ID: <139316.rc722666944@nixpkgs.nixlore.dev>
In-Reply-To: <139316.patch.f5a5a3e95c3b@nixpkgs.nixlore.dev>
References: <139316@nixpkgs.nixlore.dev> <139316.patch.f5a5a3e95c3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139316#discussion_r722666944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/threadloop/default.nix b/pkgs/development/python-modules/threadloop/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  #   flake8
> +  #   ipdb
> +  #   pytestCheckHook
> +  #   pytest-cov
> +  #   twine
> +  #   zest_releaser
> +  #   coveralls
> +  # ];

Please don't comment those. Either remove them or keep them uncommented.
