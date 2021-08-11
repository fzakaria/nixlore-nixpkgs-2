From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: explain bulk package set updates
Date: Wed, 11 Aug 2021 10:02:54 +0000
Message-ID: <127427.rc686685386@nixpkgs.nixlore.dev>
In-Reply-To: <127427.patch.7ea416c94bc6@nixpkgs.nixlore.dev>
References: <127427@nixpkgs.nixlore.dev> <127427.patch.7ea416c94bc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127427#discussion_r686685386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1602,3 +1602,33 @@ The following rules are desired to be respected:
> [...]
> +
> +Once the branch is sufficiently stable it should normally be merged
> +into the `staging` branch.
> +
> +An exemplary call to update all python libraries between minor versions
> +would be:
> +
> +```shell

````suggestion
```ShellSession
````
