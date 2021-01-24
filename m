From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.caqti: init at 1.3.0
Date: Sun, 24 Jan 2021 11:01:49 +0000
Message-ID: <110657.rc563274666@nixpkgs.nixlore.dev>
In-Reply-To: <110657.patch.5ecbb7e5c654@nixpkgs.nixlore.dev>
References: <110657@nixpkgs.nixlore.dev> <110657.patch.5ecbb7e5c654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110657#discussion_r563274666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1036,6 +1036,12 @@
>      githubId = 1015044;
>      name = "Brandon Carrell";
>    };
> +  bcc32 = {

Please put this into a separate commit with the message ``maintainers: add bcc32``.
