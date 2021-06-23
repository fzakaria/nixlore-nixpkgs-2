From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joystickwake: init at 0.2.4
Date: Wed, 23 Jun 2021 11:41:19 +0000
Message-ID: <127879.rc657012496@nixpkgs.nixlore.dev>
In-Reply-To: <127879.patch.a05435acd1b9@nixpkgs.nixlore.dev>
References: <127879@nixpkgs.nixlore.dev> <127879.patch.a05435acd1b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127879#discussion_r657012496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1220,6 +1220,16 @@
>      github = "benneti";
>      githubId = 11725645;
>    };
> +  bertof = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
