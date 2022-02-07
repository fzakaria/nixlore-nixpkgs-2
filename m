From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty-themes: init at unstable-2022-01-01
Date: Mon, 07 Feb 2022 00:13:08 +0000
Message-ID: <153505.rc800253961@nixpkgs.nixlore.dev>
In-Reply-To: <153505.patch.9b5b9101fabc@nixpkgs.nixlore.dev>
References: <153505@nixpkgs.nixlore.dev> <153505.patch.9b5b9101fabc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153505#discussion_r800253961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8444,6 +8444,12 @@
>      githubId = 3747396;
>      name = "Nathan Isom";
>    };
> +  NelsonJeppesen = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
