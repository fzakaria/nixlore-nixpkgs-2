From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python39Packages.pymc3: fix
Date: Fri, 04 Mar 2022 11:20:10 +0000
Message-ID: <161947.rc819486664@nixpkgs.nixlore.dev>
In-Reply-To: <161947.patch.c32d5cf7ca34@nixpkgs.nixlore.dev>
References: <161947@nixpkgs.nixlore.dev> <161947.patch.c32d5cf7ca34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161947#discussion_r819486664
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13977,4 +13977,10 @@
>      github = "nigelgbanks";
>      githubId = 487373;
>    };
> +  nidabdella = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
