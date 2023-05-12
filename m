From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3: add some modules
Date: Fri, 12 May 2023 17:06:52 +0000
Message-ID: <230370.rc1192615062@nixpkgs.nixlore.dev>
In-Reply-To: <230370.rc1192549355@nixpkgs.nixlore.dev>
References: <230370@nixpkgs.nixlore.dev> <230370.rc1192549355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230370#discussion_r1192615062
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi-python-client/default.nix b/pkgs/development/python-modules/openapi-python-client/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    jinja2
> +    black
> +    pydantic
> +    attrs
> +    isort
> +    shellingham
> +  ];
> +

Here's the result when using sources from Github:

![image](https://github.com/NixOS/nixpkgs/assets/252042/5883e40e-6566-49f9-a77c-fc2a832a422f)
