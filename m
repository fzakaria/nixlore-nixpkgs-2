From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xidlehook: new service
Date: Mon, 23 Nov 2020 22:40:55 +0000
Message-ID: <103857.rc529042633@nixpkgs.nixlore.dev>
In-Reply-To: <103857.patch.97ac601ffd1a@nixpkgs.nixlore.dev>
References: <103857@nixpkgs.nixlore.dev> <103857.patch.97ac601ffd1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103857#discussion_r529042633
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2613,6 +2613,12 @@
>      githubId = 231483;
>      name = "Jack Kelly";
>    };
> +  enolan = {
> +    name = "Echo Nolan";
> +    email = "echo@echonolan.net";

Please put this in a separate commit in the form of ``maintainers: add name``.
