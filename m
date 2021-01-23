From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rstcheck: init at 3.3.1
Date: Sat, 23 Jan 2021 12:22:16 +0000
Message-ID: <110553.rc563146453@nixpkgs.nixlore.dev>
In-Reply-To: <110553.patch.816c539af6cd@nixpkgs.nixlore.dev>
References: <110553@nixpkgs.nixlore.dev> <110553.patch.816c539af6cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110553#discussion_r563146453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1515,6 +1515,12 @@
>      githubId = 977929;
>      name = "Cody Allen";
>    };
> +  cemguresci = {

Please put this into a separate commit with the message ``maintainers: add cemguresci``.
