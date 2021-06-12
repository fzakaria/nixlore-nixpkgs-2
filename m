From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-power: init at 1.1.16
Date: Sat, 12 Jun 2021 19:39:13 +0000
Message-ID: <126656.rc650428562@nixpkgs.nixlore.dev>
In-Reply-To: <126656.patch.debaa484fe71@nixpkgs.nixlore.dev>
References: <126656@nixpkgs.nixlore.dev> <126656.patch.debaa484fe71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126656#discussion_r650428562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5140,6 +5140,12 @@
>      email = "jwilberding@afiniate.com";
>      name = "Jordan Wilberding";
>    };
> +  jwoudenberg = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
