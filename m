From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: explain bulk package set updates
Date: Wed, 11 Aug 2021 23:54:12 +0000
Message-ID: <127427.rc687269839@nixpkgs.nixlore.dev>
In-Reply-To: <127427.rc686685386@nixpkgs.nixlore.dev>
References: <127427@nixpkgs.nixlore.dev> <127427.rc686685386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127427#discussion_r687269839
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

shell is the real name of bash and ShellSession is for shell examples with $ and maybe output. See https://github.com/github/linguist/blob/fec30b07654881001603ce05cc772b56d8d87060/lib/linguist/languages.yml#L5594
