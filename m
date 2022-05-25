From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] routedns: init at 0.1.5
Date: Wed, 25 May 2022 22:21:41 +0000
Message-ID: <174446.rc882160111@nixpkgs.nixlore.dev>
In-Reply-To: <174446.patch.88e182b3bf46@nixpkgs.nixlore.dev>
References: <174446@nixpkgs.nixlore.dev> <174446.patch.88e182b3bf46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174446#discussion_r882160111
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14635,4 +14635,11 @@
>      github = "snpschaaf";
>      githubId = 105843013;
>    };
> +  jsimonetti = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
