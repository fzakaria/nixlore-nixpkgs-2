From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polypane: init at 10.0.1
Date: Mon, 07 Feb 2022 13:12:12 +0000
Message-ID: <158159.rc800640511@nixpkgs.nixlore.dev>
In-Reply-To: <158159.patch.5e9f495449d9@nixpkgs.nixlore.dev>
References: <158159@nixpkgs.nixlore.dev> <158159.patch.5e9f495449d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158159#discussion_r800640511
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7523,16 +7523,6 @@
>      githubId = 29855073;
>      name = "Michael Colicchia";
>    };
> -  matdsoupe = {

You also need to update https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/earthly/default.nix#L40
