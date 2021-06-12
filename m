From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] efont-unicode: init at 0.4.2
Date: Sat, 12 Jun 2021 22:59:06 +0000
Message-ID: <126593.rc650444874@nixpkgs.nixlore.dev>
In-Reply-To: <126593.patch.40f58ac5ab14@nixpkgs.nixlore.dev>
References: <126593@nixpkgs.nixlore.dev> <126593.patch.40f58ac5ab14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126593#discussion_r650444874
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7207,6 +7207,16 @@
> [...]
> +  ncfavier = {
> +    email = "n@monade.li";
> +    github = "ncfavier";
> +    githubId = 4323933;
> +    name = "Naïm Favier";
> +    keys = [{
> +      longkeyid = "rsa2048/0x49B07322580B7EE2";
> +      fingerprint = "51A0 705E 7DD2 3CBC 5EAA  B43E 49B0 7322 580B 7EE2";

Note: email and github id checks out, also verified the PGP key is the same used to sign the commit.
