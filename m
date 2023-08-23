From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pkgs: add consideration for new packages
Date: Wed, 23 Aug 2023 13:59:13 +0000
Message-ID: <250352.rc1303068372@nixpkgs.nixlore.dev>
In-Reply-To: <250352.patch.34a465b74255@nixpkgs.nixlore.dev>
References: <250352@nixpkgs.nixlore.dev> <250352.patch.34a465b74255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250352#discussion_r1303068372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -23,7 +23,25 @@ See the [CONTRIBUTING.md](../CONTRIBUTING.md) document for more general informat
> [...]
> +* Are you willing to maintain the package? You should care enough about the package to be willing to keep it up and running for at least one complete Nixpkgs' release life-cycle.
> +
> +If any of these questions' answer is no, then you should probably not add the
> +package.
> +
> +This is section describes a general framework of understanding and exceptions might apply.
> +
> +Luckily it's pretty easy to maintain your own package set with Nix , which can then be added to the [Nix User Repository](https://github.com/nix-community/nur) project.

```suggestion
Luckily it's pretty easy to maintain your own package set with Nix, which can then be added to the [Nix User Repository](https://github.com/nix-community/nur) project.
```
