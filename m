From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bic: init at 1.0.0
Date: Fri, 09 Jul 2021 23:12:06 +0000
Message-ID: <129678.rc667249777@nixpkgs.nixlore.dev>
In-Reply-To: <129678.patch.14930cbad413@nixpkgs.nixlore.dev>
References: <129678@nixpkgs.nixlore.dev> <129678.patch.14930cbad413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129678#discussion_r667249777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4207,6 +4207,12 @@
>      githubId = 131599;
>      name = "Martin Weinelt";
>    };
> +  hexagonal-sun = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
