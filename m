From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.eliot: init at 1.12.0
Date: Fri, 19 Jun 2020 10:10:51 +0000
Message-ID: <91049.rc442753629@nixpkgs.nixlore.dev>
In-Reply-To: <91049.patch.4aa6415d112f@nixpkgs.nixlore.dev>
References: <91049@nixpkgs.nixlore.dev> <91049.patch.4aa6415d112f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91049#discussion_r442753629
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eliot/default.nix b/pkgs/development/python-modules/eliot/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    boltons
> +    cffi
> +    six
> +  ];
> +
> +  meta = {
> +    description = "Eliot: the logging system that tells you *why* it happened.";
> +    homepage = "https://eliot.reathedocs.io";

typo readthedocs
