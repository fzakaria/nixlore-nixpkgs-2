From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] earthly: init at 0.5.11
Date: Mon, 10 May 2021 17:48:36 +0000
Message-ID: <121524.rc629555010@nixpkgs.nixlore.dev>
In-Reply-To: <121524.patch.ee6e39fdb81c@nixpkgs.nixlore.dev>
References: <121524@nixpkgs.nixlore.dev> <121524.patch.ee6e39fdb81c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121524#discussion_r629555010
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11162,6 +11162,12 @@
>      githubId = 26458780;
>      name = "Matthew Croughan";
>    };
> +  mdsp = {

Please put this into a separate commit with the message ``maintainers: add mdsp`` and sort it alphabetically.
