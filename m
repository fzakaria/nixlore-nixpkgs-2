From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.abjad: init at 3.19
Date: Sun, 10 Sep 2023 03:20:14 +0000
Message-ID: <254114.rc1320682450@nixpkgs.nixlore.dev>
In-Reply-To: <254114.rc1320469034@nixpkgs.nixlore.dev>
References: <254114@nixpkgs.nixlore.dev> <254114.rc1320469034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254114#discussion_r1320682450
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uqbar/default.nix b/pkgs/development/python-modules/uqbar/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  propagatedBuildInputs = [
> +    setuptools
> +    pip
> +    black
> +    unidecode
> +    sphinx
> +  ];
> +

What is the error message?
Can you add it as a comment?
