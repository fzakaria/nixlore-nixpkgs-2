From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.brian2: init at 2.5.1
Date: Wed, 09 Nov 2022 21:35:17 +0000
Message-ID: <198885.rc1018435870@nixpkgs.nixlore.dev>
In-Reply-To: <198885.patch.18d6f1352087@nixpkgs.nixlore.dev>
References: <198885@nixpkgs.nixlore.dev> <198885.patch.18d6f1352087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198885#discussion_r1018435870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brian2/default.nix b/pkgs/development/python-modules/brian2/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    jinja2
> +    numpy
> +    pyparsing
> +    setuptools
> +    sympy
> +  ];
> +
> +  # fails with TypeError

What kind of type error? Can you paist the errror?
