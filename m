From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Mon, 14 Jun 2021 18:02:56 +0000
Message-ID: <126531.rc651163185@nixpkgs.nixlore.dev>
In-Reply-To: <126531.patch.2f3ff0fbe0b4@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.patch.2f3ff0fbe0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r651163185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2983,6 +2983,12 @@
>      githubId = 57923898;
>      name = "Elyhaka";
>    };
> +  em0lar = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
