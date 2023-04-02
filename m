From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gasket: init at 1.0-18
Date: Sun, 02 Apr 2023 00:03:57 +0000
Message-ID: <224254.rc1155215372@nixpkgs.nixlore.dev>
In-Reply-To: <224254.rc1155193510@nixpkgs.nixlore.dev>
References: <224254@nixpkgs.nixlore.dev> <224254.rc1155193510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224254#discussion_r1155215372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8344,6 +8344,13 @@
>      githubId = 2422454;
>      name = "Kai Wohlfahrt";
>    };
> +  kylehendricks = {
> +    name = "Kyle Hendricks";
> +    email = "kyle-github@mail.hendricks.nu";
> +

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
