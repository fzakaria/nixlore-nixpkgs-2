From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Wed, 23 Nov 2022 19:10:45 +0000
Message-ID: <201798.rc1030797800@nixpkgs.nixlore.dev>
In-Reply-To: <201798.rc1027231600@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev> <201798.rc1027231600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#discussion_r1030797800
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sapling/default.nix b/pkgs/applications/version-management/sapling/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +      ln -s ${decorator} decorator-5.0.9-py3-none-any.whl
> +      ln -s ${pickleshare} pickleshare-0.7.5-py2.py3-none-any.whl
> +      ln -s ${Pygments} Pygments-2.9.0-py3-none-any.whl
> +      ln -s ${traitlets} traitlets-4.3.3-py2.py3-none-any.whl
> +      ln -s ${six} six-1.16.0-py2.py3-none-any.whl
> +      ln -s ${ipython_genutils} ipython_genutils-0.2.0-py2.py3-none-any.whl
> +      ln -s ${ipdb} ipdb-0.13.9.tar.gz
> +      ln -s ${Cython} Cython-0.29.26.tar.gz )

Good, because luckily we have hundreds of amazing and talented contributors who aren't afraid to roll up their sleeves and do what it takes to be part of a *community*, and part of that means doing dirty work, sometimes. It's never too late to know this feeling, if you want to really participate. But until then, don't bother or offer any more "help" or "suggestions" like this.
