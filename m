From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gcsfs: init at 2021.04.0
Date: Fri, 23 Apr 2021 03:12:50 +0000
Message-ID: <120173.rc618909747@nixpkgs.nixlore.dev>
In-Reply-To: <120173.rc618212634@nixpkgs.nixlore.dev>
References: <120173@nixpkgs.nixlore.dev> <120173.rc618212634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120173#discussion_r618909747
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6977,6 +6977,12 @@
>      githubId = 818502;
>      name = "Nathan Yong";
>    };
> +  nbren12 = {

I think I picked the wrong default answer.

The correct one is:

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
