From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multus-cni: init at 3.7.1
Date: Tue, 18 May 2021 00:24:06 +0000
Message-ID: <122157.rc633947966@nixpkgs.nixlore.dev>
In-Reply-To: <122157.patch.cdeaa30ae12e@nixpkgs.nixlore.dev>
References: <122157@nixpkgs.nixlore.dev> <122157.patch.cdeaa30ae12e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122157#discussion_r633947966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7451,6 +7451,12 @@
>      githubId = 1538622;
>      name = "Michael Reilly";
>    };
> +  onixie = {

Please put this into a separate commit with the message ``maintainers: add onixie`` and sort it alphabetically.
