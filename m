From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/lemmy: init
Date: Fri, 02 Sep 2022 09:37:08 +0000
Message-ID: <189420.rc961491567@nixpkgs.nixlore.dev>
In-Reply-To: <189420.patch.4bca2b199fd7@nixpkgs.nixlore.dev>
References: <189420@nixpkgs.nixlore.dev> <189420.patch.4bca2b199fd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189420#discussion_r961491567
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8621,6 +8621,10 @@
>        fingerprint = "FEF0 AE2D 5449 3482 5F06  40AA 186A 1EDA C5C6 3F83";
>      }];
>    };
> +  mightyiam = {
> +    name = "Shahar Dawn Or";
> +    github = "mightyiam";

you also need githubid and email.
I can't remember off the top of my head how to get that, but googling should help you there.
