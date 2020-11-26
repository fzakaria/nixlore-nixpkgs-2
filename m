From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ifcopenshell: init at 0.6.0b
Date: Thu, 26 Nov 2020 21:16:50 +0000
Message-ID: <99246.rc531226570@nixpkgs.nixlore.dev>
In-Reply-To: <99246.patch.a7a00824e44e@nixpkgs.nixlore.dev>
References: <99246@nixpkgs.nixlore.dev> <99246.patch.a7a00824e44e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99246#discussion_r531226570
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2817,6 +2817,12 @@
>      githubId = 541748;
>      name = "Felipe Espinoza";
>    };
> +  fehnomenal = {
> +    email = "fehnomenal@fehn.systems";
> +    github = "fehnomenal";
> +    githubId = 9959940;
> +    name = "Andreas Fehn";

Please put this into a separate commit with the message: ``maintainers: add fehnomenal``.
