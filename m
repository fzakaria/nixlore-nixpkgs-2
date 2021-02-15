From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_Add_'extraLdPath'_option_to_JetBrains_products_?= =?utf-8?q?&_Fix_JDK_download_fea=E2=80=A6?=
Date: Mon, 15 Feb 2021 01:45:45 +0000
Message-ID: <112268.rc575903571@nixpkgs.nixlore.dev>
In-Reply-To: <112268.patch.6af5b71c6be0@nixpkgs.nixlore.dev>
References: <112268@nixpkgs.nixlore.dev> <112268.patch.6af5b71c6be0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112268#discussion_r575903571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10698,4 +10698,10 @@
>      github = "felixscheinost";
>      githubId = 31761492;
>    };
> +  gytis-ivaskevicius = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
